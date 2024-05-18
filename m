From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coreutils: Fix build on native FreeBSD
Date: Sat, 18 May 2024 07:06:15 +0000
Message-ID: <311764.rc1605690570@nixpkgs.nixlore.dev>
In-Reply-To: <311764.patch.6ece60868932@nixpkgs.nixlore.dev>
References: <311764@nixpkgs.nixlore.dev> <311764.patch.6ece60868932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311764#discussion_r1605690570
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -16,7 +16,7 @@
>  , minimal ? true
>  , withOpenssl ? !minimal, openssl
>  , withPrefix ? false
> -, singleBinary ? "symlinks" # you can also pass "shebangs" or false
> +, singleBinary ? if stdenv.isFreeBSD then false else "symlinks" # you can also pass "shebangs" or false

Link to upstream issue, either here or in commit message?
