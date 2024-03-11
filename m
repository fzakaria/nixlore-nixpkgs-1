From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Mon, 11 Mar 2024 16:57:39 +0000
Message-ID: <286822.rc1520080753@nixpkgs.nixlore.dev>
In-Reply-To: <286822.rc1515269972@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev> <286822.rc1515269972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#discussion_r1520080753
X-GitHub-Login: teto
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

nope, I wanted to echo the newlines. I am not sure what's best actually, do several fail calls or keep the newline ?  anyway this patch made actually harder to look at teh differences because $1  and $2 now dont start on same line. 
What I would like best is to show inline diffs. I know git diff can be used outside repos, not sure about enabling inline diffs, wether it's worth or not.
