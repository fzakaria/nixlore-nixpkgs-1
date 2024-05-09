From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcehut: Fix werkzueg dependency build
Date: Thu, 09 May 2024 01:04:54 +0000
Message-ID: <309325.rc1594849643@nixpkgs.nixlore.dev>
In-Reply-To: <309325.rc1594808384@nixpkgs.nixlore.dev>
References: <309325@nixpkgs.nixlore.dev> <309325.rc1594808384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309325#discussion_r1594849643
X-GitHub-Login: pyrox0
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

Confirmed this, will send in a PR to fix it.
