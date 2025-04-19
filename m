From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autoPatchPkgConfigHook: init
Date: Sat, 19 Apr 2025 13:08:37 +0000
Message-ID: <394610.rc2051472778@nixpkgs.nixlore.dev>
In-Reply-To: <394610.rc2049562380@nixpkgs.nixlore.dev>
References: <394610@nixpkgs.nixlore.dev> <394610.rc2049562380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394610#discussion_r2051472778
X-GitHub-Login: marcin-serwin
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

> Is this actually intended to be a different pkgconf than above propagated pkg-config?

Yes, the `pkg-config` in propagated build inputs is the freedesktop's implementation which is currently the default in nixpkgs. We can't use it in the `patch-pc.py` because it does not support the `--path` flag. I want to avoid packages having both `pkg-config` and `pkgconf` in their `nativeBuildInputs` so I propagate the `pkg-config` to ensure that its setup hook is registered while the script uses `pkgconf`. Once nixpkgs switches to `pkgconf` this can be simplified to propagating `pkgconf` and the script using the the program from `PATH`.
