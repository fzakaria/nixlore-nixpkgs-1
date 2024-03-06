From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Wed, 06 Mar 2024 23:27:49 +0000
Message-ID: <286822.rc1515282855@nixpkgs.nixlore.dev>
In-Reply-To: <286822.patch.640cdcb814ce@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev> <286822.patch.640cdcb814ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#discussion_r1515282855
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/luajit/default.nix b/pkgs/development/interpreters/luajit/default.nix
> @@ -98,6 +103,7 @@ stdenv.mkDerivation rec {
>      "DEFAULT_CC=cc"
>      "CROSS=${stdenv.cc.targetPrefix}"
>      "HOST_CC=${buildStdenv.cc}/bin/cc"
> +    "LUA_ROOT=$out"

1. this is unnecessary, PREFIX is already set
2. makeFlags get quoted at the shell level, so this would have to be `$(out)`
3. i'm not sure it would do anything even if it used the correct syntax
