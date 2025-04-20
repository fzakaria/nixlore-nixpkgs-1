From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: --add-flags arguments now properly escaped
Date: Sun, 20 Apr 2025 02:14:32 +0000
Message-ID: <397604.rc2051617299@nixpkgs.nixlore.dev>
In-Reply-To: <397604.rc2051472569@nixpkgs.nixlore.dev>
References: <397604@nixpkgs.nixlore.dev> <397604.rc2051472569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397604#discussion_r2051617299
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh b/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh
> @@ -215,8 +215,8 @@ addFlags() {
>          reenableGlob=1
>      fi
>      set -o noglob
> -    # shellcheck disable=SC2086
> -    before=($1) after=($2)
> +    eval "before=($1)"
> +    eval "after=($2)"

ok. I will come up with new changes. Testing some.

Thought they worked, but not quite. Very close though.

Very glad to know I can use xargs
