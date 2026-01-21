From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] universal-android-debloater: allow darwin
Date: Wed, 21 Jan 2026 10:48:14 +0000
Message-ID: <356117.rc2712010088@nixpkgs.nixlore.dev>
In-Reply-To: <356117.patch.7497575c431b@nixpkgs.nixlore.dev>
References: <356117@nixpkgs.nixlore.dev> <356117.patch.7497575c431b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356117#discussion_r2712010088
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/universal-android-debloater/package.nix b/pkgs/by-name/un/universal-android-debloater/package.nix
> @@ -74,6 +75,7 @@ rustPlatform.buildRustPackage rec {
>      license = lib.licenses.gpl3Only;
>      mainProgram = "uad-ng";
>      maintainers = with lib.maintainers; [ lavafroth ];
> -    platforms = lib.platforms.linux;
> +    broken = with stdenv.hostPlatform; isDarwin && isx86_64;
> +    platforms = with lib.platforms; linux ++ darwin;

This has no effect because:

```
       … while evaluating attribute 'postInstall' of derivation 'universal-android-debloater-1.2.0'
         at /home/doron/.cache/nixpkgs-review/pr-356117-1/nixpkgs/pkgs/by-name/un/universal-android-debloater/package.nix:52:3:
           51|
           52|   postInstall = ''
             |   ^
           53|     wrapProgram $out/bin/uad-ng --prefix LD_LIBRARY_PATH : ${

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘wayland-1.24.0’ in /home/doron/.cache/nixpkgs-review/pr-356117-1/nixpkgs/pkgs/development/libraries/wayland/default.nix:98 is not available on the requested hostPlatform:
```
