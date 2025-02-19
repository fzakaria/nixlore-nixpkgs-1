From: "zestsystem" <zestsystem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eas-cli: fix most functionalities missing and dangling symlink
Date: Wed, 19 Feb 2025 07:02:12 +0000
Message-ID: <382261.rc1961064343@nixpkgs.nixlore.dev>
In-Reply-To: <382261.rc1960980321@nixpkgs.nixlore.dev>
References: <382261@nixpkgs.nixlore.dev> <382261.rc1960980321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382261#discussion_r1961064343
X-GitHub-Login: zestsystem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/eas-cli/package.nix b/pkgs/by-name/ea/eas-cli/package.nix
> @@ -30,23 +28,21 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>    nativeBuildInputs = [
>      yarnConfigHook
>      yarnBuildHook
> -    yarnInstallHook
>      nodejs
> +    patchelf

`/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh: line 23: patchelf: command not found`
I get this unless I explicitly put patchelf in buildInput. I'm on nix-darwin so maybe thats why?
