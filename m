From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wfview: init at 2.10, {libsForQt5,kdePackages}.qcustomplot: init at 2.1.1
Date: Sun, 11 May 2025 22:30:36 +0000
Message-ID: <404699.rc2083637254@nixpkgs.nixlore.dev>
In-Reply-To: <404699.patch.9d500f45ea13@nixpkgs.nixlore.dev>
References: <404699@nixpkgs.nixlore.dev> <404699.patch.9d500f45ea13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404699#discussion_r2083637254
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wf/wfview/package.nix b/pkgs/by-name/wf/wfview/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    ])
> +  );
> +
> +  nativeBuildInputs = with kdePackages; [
> +    wrapQtAppsHook
> +    qmake
> +  ];
> +

On Darwin `wfview` is installed at `$out/bin/wfview.app/Contents/MacOS/wfview`, which is not optimal. It's better to do something like this in `postInstall`:

https://github.com/NixOS/nixpkgs/blob/0922a79cf39fcb7944ae1aaf2099ff6a4f904500/pkgs/applications/networking/instant-messengers/discord/darwin.nix#L58-L70

In short, we'd move the bundle to `$out/Applications/wfview.app` and make a wrapper of `$out/Applications/wfview.app/Contents/MacOS/wfview` at `$out/bin/wfview`.

```nix
  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
    mkdir -p "$out/Applications"
    mv "$out/bin/wfview.app" "$out/Applications/wfview.app"
    makeWrapper "$out/Applications/wfview.app/Contents/MacOS/wfview" "$out/bin/wfview"
  '';
```
