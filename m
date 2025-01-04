From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seafile-server: fix broken build on GCC 14
Date: Sat, 04 Jan 2025 04:41:47 +0000
Message-ID: <370753.rc1902285766@nixpkgs.nixlore.dev>
In-Reply-To: <370753.rc1902253597@nixpkgs.nixlore.dev>
References: <370753@nixpkgs.nixlore.dev> <370753.rc1902253597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370753#discussion_r1902285766
X-GitHub-Login: melvyn2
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

That commit also has a logic change beyond fixing the build so I'd rather just use the PR patch. I've moved it into a local file which should address the issue.
