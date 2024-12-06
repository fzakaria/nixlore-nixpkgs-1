From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.patchNupkgs: fix patchelf usage
Date: Fri, 06 Dec 2024 20:43:40 +0000
Message-ID: <361450.rc1873968299@nixpkgs.nixlore.dev>
In-Reply-To: <361450.rc1873952849@nixpkgs.nixlore.dev>
References: <361450@nixpkgs.nixlore.dev> <361450.rc1873952849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361450#discussion_r1873968299
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/patch-nupkgs.nix b/pkgs/development/compilers/dotnet/patch-nupkgs.nix
> @@ -31,45 +31,54 @@ writeShellScriptBin "patch-nupkgs" (
> [...]
>        [[ -d "$x" ]] && [[ -f "$x"/.nupkg.metadata ]] \
>          && [[ ! -f "$x"/.nix-patched ]] || continue
>        echo "Patching package $x"
>        find "$x" -type f -print0 | while IFS= read -rd "" p; do
>          if [[ "$p" != *.nix-patched ]] \
> -          && isELF "$p" \
> -          && ${patchelf}/bin/patchelf --print-interpreter "$p" &>/dev/null; then
> +          && isNonStaticExecutableELF "$p" \

No, we could revert back to the original `isELF`.
