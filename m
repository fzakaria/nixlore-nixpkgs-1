From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.strings: add `trim`
Date: Tue, 28 May 2024 20:53:35 +0000
Message-ID: <315411.rc1617880205@nixpkgs.nixlore.dev>
In-Reply-To: <315411.rc1617816541@nixpkgs.nixlore.dev>
References: <315411@nixpkgs.nixlore.dev> <315411.rc1617816541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315411#discussion_r1617880205
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -158,6 +158,24 @@ rec {
>    */
>    replicate = n: s: concatStrings (lib.lists.replicate n s);
>  
> +  /*
> +    Remove leading and trailing whitespace from a string.
> +
> +    Whitespace is defined as any characters matching the regex
> +    `[[:space:]]`.

> there's also [these space characters](https://en.wikipedia.org/wiki/Whitespace_character#Unicode)

That's why I'd prefer we use a well defined class like `[:space:]`, but if it is non-deterministic that's less than ideal.

Either way, I'll add some more tests for whatever chars we deem to be whitespace/non-whitespace.
