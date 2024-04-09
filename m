From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: electron-unwrapped-28.2.10
Date: Tue, 09 Apr 2024 22:28:38 +0000
Message-ID: <302457.c2046144987@nixpkgs.nixlore.dev>
In-Reply-To: <302457@nixpkgs.nixlore.dev>
References: <302457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302457#issuecomment-2046144987
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround:

```
  nixpkgs = {
    config.packageOverrides = pkgs: rec {
      electron_28 = pkgs.electron_28.overrideAttrs
        (oldAttrs: rec {

          buildCommand =
            let
              electron-unwrapped = pkgs.electron_28.passthru.unwrapped.overrideAttrs (oldAttrs: rec {
                postPatch = builtins.replaceStrings [ "--exclude='src/third_party/blink/web_tests/*'" ] [ "--exclude='src/third_party/blink/web_tests/*' --exclude='src/content/test/data/*'" ] oldAttrs.postPatch;
              });
            in
            ''
              gappsWrapperArgsHook
              mkdir -p $out/bin
              makeWrapper "${electron-unwrapped}/libexec/electron/electron" "$out/bin/electron" \
                "''${gappsWrapperArgs[@]}" \
                --set CHROME_DEVEL_SANDBOX $out/libexec/electron/chrome-sandbox

              ln -s ${electron-unwrapped}/libexec $out/libexec
            '';
        });
      electron = pkgs.electron.overrideAttrs
        (oldAttrs: rec {
          buildCommand =
            let
              electron-unwrapped = pkgs.electron.passthru.unwrapped.overrideAttrs (oldAttrs: rec {
                postPatch = builtins.replaceStrings [ "--exclude='src/third_party/blink/web_tests/*'" ] [ "--exclude='src/third_party/blink/web_tests/*' --exclude='src/content/test/data/*'" ] oldAttrs.postPatch;
              });
            in
            ''
              gappsWrapperArgsHook
              mkdir -p $out/bin
              makeWrapper "${electron-unwrapped}/libexec/electron/electron" "$out/bin/electron" \
                "''${gappsWrapperArgs[@]}" \
                --set CHROME_DEVEL_SANDBOX $out/libexec/electron/chrome-sandbox

              ln -s ${electron-unwrapped}/libexec $out/libexec
            '';
        });
    };
  };
```
