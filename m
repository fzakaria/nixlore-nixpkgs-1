From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: only log hooks if $NIX_DEBUG >= 4
Date: Thu, 01 Aug 2024 21:17:54 +0000
Message-ID: <331560.rc1700877139@nixpkgs.nixlore.dev>
In-Reply-To: <331560.patch.d8fbb1621900@nixpkgs.nixlore.dev>
References: <331560@nixpkgs.nixlore.dev> <331560.patch.d8fbb1621900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331560#discussion_r1700877139
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -47,12 +47,30 @@ getAllOutputNames() {
> [...]
> +#   0   Error
> +#   1   Warn
> +#   2   Notice
> +#   3   Info
> +#   4   Talkative
> +#   5   Chatty
> +#   6   Debug
> +#   7   Vomit

Maybe we can declare `nixLog{Error,Warn,…}` for convenience? I think it’d be more readable compared to `nixLog 4`. Alternatively, declare an associative array to remap human-readable log levels to numbers.
