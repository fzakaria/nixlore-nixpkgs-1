From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autoPatchPkgConfigHook: init
Date: Thu, 17 Apr 2025 20:01:31 +0000
Message-ID: <394610.rc2049562380@nixpkgs.nixlore.dev>
In-Reply-To: <394610.r2776764202@nixpkgs.nixlore.dev>
References: <394610@nixpkgs.nixlore.dev> <394610.r2776764202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394610#discussion_r2049562380
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1004,6 +1004,36 @@ with pkgs;
> [...]
> +
> +              shopt -s nullglob
> +              for pc in $prefix/{lib,lib64,share}/pkgconfig/*.pc; do
> +                  echo Fixing require paths in $pc file
> +
> +                  if ! ${lib.getExe python3Minimal} \
> +                    ${../build-support/setup-hooks/patch-pc.py} \
> +                    ${lib.getExe pkgconf} "$pc" > "$pc.patched"; then

Is this actually intended to be a different `pkgconf` than above propagated `pkg-config`? Might it make more sense to make a `let...in` for the whole block and use the same here as in propagation?
