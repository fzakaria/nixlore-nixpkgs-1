From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.cli.escapeShellArg{,s}: Only escape when necessary
Date: Sat, 10 Aug 2024 20:31:34 +0000
Message-ID: <333744.rc1712715399@nixpkgs.nixlore.dev>
In-Reply-To: <333744.patch.f9f41ceaeaef@nixpkgs.nixlore.dev>
References: <333744@nixpkgs.nixlore.dev> <333744.patch.f9f41ceaeaef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333744#discussion_r1712715399
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -1080,6 +1080,67 @@ rec {
> [...]
> +    escapeBashArg "foobar"
> +    => "foobar"
> +    ```
> +
> +    :::
> +  */
> +  escapeBashArg = arg:
> +    if match ".*[]\\[\"'[:space:]\\\\#$&(){}<>|;*?=!~].*" arg == null

I'm having a hard time grasping this regex. What's going on with `[]\\[...]`?

And it would be great to link to some reference showing that these are all the characters that need to be escaped, so that we can be sure we aren't missing any. In particular I'm also wondering about things like newlines, random ASCII, but also Unicode. And if we can't make a reasonable and reliable deny-list of characters, an allow-list might be a better choice instead.
