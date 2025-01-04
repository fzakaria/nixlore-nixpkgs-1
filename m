From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seafile-server: fix broken build on GCC 14
Date: Sat, 04 Jan 2025 05:01:04 +0000
Message-ID: <370753.rc1902289399@nixpkgs.nixlore.dev>
In-Reply-To: <370753.rc1902253597@nixpkgs.nixlore.dev>
References: <370753@nixpkgs.nixlore.dev> <370753.rc1902253597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370753#discussion_r1902289399
X-GitHub-Login: JohnRTitor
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

I thought the PR merged is _very unlikely_ to change? Also we should avoid vendoring patches as this just leads to size increase of nixpkgs tarball.
