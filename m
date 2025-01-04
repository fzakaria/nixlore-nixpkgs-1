From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seafile-server: fix broken build on GCC 14
Date: Sat, 04 Jan 2025 00:42:25 +0000
Message-ID: <370753.rc1902253597@nixpkgs.nixlore.dev>
In-Reply-To: <370753.patch.3d8dc15ab30b@nixpkgs.nixlore.dev>
References: <370753@nixpkgs.nixlore.dev> <370753.patch.3d8dc15ab30b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370753#discussion_r1902253597
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seafile-server/package.nix b/pkgs/by-name/se/seafile-server/package.nix
> @@ -69,6 +70,13 @@ stdenv.mkDerivation {
>      oniguruma
>    ];
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/haiwen/seafile-server/pull/658.patch";

This is a dynamic URL and can change if the PR above is ever changed (though this is unlikely), so it's not a good idea to depend on

It'd be better to use the commits of the PR directly -- or better yet the commit on master the maintainer [mentioned](https://github.com/haiwen/seafile-server/pull/658#issuecomment-21754147580) in this PR, which I believe is https://github.com/haiwen/seafile-server/commit/84eb58f01caef07b857cef524543c15709965746
