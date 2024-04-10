From: "samualtnorman" <samualtnorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: electron-unwrapped-28.2.10
Date: Wed, 10 Apr 2024 12:13:33 +0000
Message-ID: <302457.c2047385985@nixpkgs.nixlore.dev>
In-Reply-To: <302457@nixpkgs.nixlore.dev>
References: <302457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302457#issuecomment-2047385985
X-GitHub-Login: samualtnorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Workaround:
>
> ```
>   nixpkgs = {
>     config.packageOverrides = pkgs: rec {
>       electron_28 = pkgs.electron_28.overrideAttrs
>         (oldAttrs: rec {
> 
>           buildCommand =
>             let
>               electron-unwrapped = pkgs.electron_28.passthru.unwrapped.overrideAttrs (oldAttrs: rec {
>                 postPatch = builtins.replaceStrings [ "--exclude='src/third_party/blink/web_tests/*'" ] [ "--exclude='src/third_party/blink/web_tests/*' --exclude='src/content/test/data/*'" ] oldAttrs.postPatch;
>               });
>             in
>             ''
>               gappsWrapperArgsHook
>               mkdir -p $out/bin
>               makeWrapper "${electron-unwrapped}/libexec/electron/electron" "$out/bin/electron" \
>                 "''${gappsWrapperArgs[@]}" \
>                 --set CHROME_DEVEL_SANDBOX $out/libexec/electron/chrome-sandbox
> 
>               ln -s ${electron-unwrapped}/libexec $out/libexec
>             '';
>         });
>       electron = pkgs.electron.overrideAttrs
>         (oldAttrs: rec {
>           buildCommand =
>             let
>               electron-unwrapped = pkgs.electron.passthru.unwrapped.overrideAttrs (oldAttrs: rec {
>                 postPatch = builtins.replaceStrings [ "--exclude='src/third_party/blink/web_tests/*'" ] [ "--exclude='src/third_party/blink/web_tests/*' --exclude='src/content/test/data/*'" ] oldAttrs.postPatch;
>               });
>             in
>             ''
>               gappsWrapperArgsHook
>               mkdir -p $out/bin
>               makeWrapper "${electron-unwrapped}/libexec/electron/electron" "$out/bin/electron" \
>                 "''${gappsWrapperArgs[@]}" \
>                 --set CHROME_DEVEL_SANDBOX $out/libexec/electron/chrome-sandbox
> 
>               ln -s ${electron-unwrapped}/libexec $out/libexec
>             '';
>         });
>     };
>   };
> ```
I'm on NixOS 23.05 and I pick certain applications to use the unstable branch.
I'm currently hitting this build failure.
My `configuration.nix` looks something like:
```nix
let unstable = import <nixos-unstable> { config.allowUnfree = true; }; in
{ config, pkgs, lib, ... }: {
	# ...
	
	users.users.samual.packages = with pkgs; [
		firefox
		# ...
		unstable.obsidian
		# ...
	];

	# ...
}
```
I've tried and failed multiple times to adapt your workaround to work with my setup.
How would I integrate your workaround with my setup?
