From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Wed, 06 Mar 2024 23:10:14 +0000
Message-ID: <286822.rc1515269972@nixpkgs.nixlore.dev>
In-Reply-To: <286822.patch.815d3683f704@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev> <286822.patch.815d3683f704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#discussion_r1515269972
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/tests/assert.sh b/pkgs/development/interpreters/lua-5/tests/assert.sh
> @@ -3,19 +3,19 @@
>  # Example:
>  #     fail "It should have been but it wasn't to be"
>  function fail() {
> -    echo "$1"
> +    echo -e "$1"

`echo -e` evaluates backslash escape sequences, did you mean to do `>&2` to print to stderr?
