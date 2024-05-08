From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcehut: Fix werkzueg dependency build
Date: Wed, 08 May 2024 23:36:24 +0000
Message-ID: <309325.rc1594808384@nixpkgs.nixlore.dev>
In-Reply-To: <309325.patch.563a41d61621@nixpkgs.nixlore.dev>
References: <309325@nixpkgs.nixlore.dev> <309325.patch.563a41d61621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309325#discussion_r1594808384
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sourcehut/default.nix b/pkgs/applications/version-management/sourcehut/default.nix
> @@ -64,6 +65,13 @@ let
>            inherit version;
>            hash = "sha256-VUslfHS763oNJUFgpPj/4YUkP1KlIDUGC3Ycpi2XfwM=";
>          };
> +        # Fixes a test failure with Pytest 8
> +        patches = (oldAttrs.patches or []) ++ [
> +          (fetchpatch {
> +            url = "https://github.com/pallets/werkzeug/commit/4e5bdca7f8227d10cae828f8064fb98190ace4aa.patch";
> +            hash = "sha256-H45/YF9zaOUg6UqEEus4uBeGA/TjynuJZcRyc6BHQ30=";

this hash seems wrong and should be:
```
 hash = "sha256-83doVvfdpymlAB0EbfrHmuoKE5B2LJbFq+AY2xGpnl4=";
```
see: https://hydra.nixos.org/build/259069084
and
https://malob.github.io/nix-review-tools-reports/nixpkgs:trunk/nixpkgs_trunk_1806175.html

verified that updating the hash allows `nix-build -A sourcehut.todosrht` to succeed.
