From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autoPatchPkgConfigHook: init
Date: Thu, 05 Nov 2026 20:49:59 +0000
Message-ID: <394610.rc4485900610@nixpkgs.nixlore.dev>
In-Reply-To: <394610.rc2049562380@nixpkgs.nixlore.dev>
References: <394610@nixpkgs.nixlore.dev> <394610.rc2049562380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394610#discussion_r4485900610
X-GitHub-Login: RossSmyth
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

> because it does not support the --path flag

you can do `pkg-config --variable=pcfiledir` which is almost the same, you just need to append the module name yourself.
