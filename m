From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.patchNupkgs: fix patchelf usage
Date: Fri, 06 Dec 2024 20:33:57 +0000
Message-ID: <361450.rc1873952849@nixpkgs.nixlore.dev>
In-Reply-To: <361450.patch.a00e463c988f@nixpkgs.nixlore.dev>
References: <361450@nixpkgs.nixlore.dev> <361450.patch.a00e463c988f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361450#discussion_r1873952849
X-GitHub-Login: corngood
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

Do we still need `isNonStaticExecutableELF` after the other changes?  `isELF` was borrowed from elsewhere in nixpkgs, and I was hoping to move it to a common location at some point.
