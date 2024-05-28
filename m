From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.strings: add `trim`
Date: Tue, 28 May 2024 22:43:03 +0000
Message-ID: <315411.rc1617965524@nixpkgs.nixlore.dev>
In-Reply-To: <315411.rc1617816541@nixpkgs.nixlore.dev>
References: <315411@nixpkgs.nixlore.dev> <315411.rc1617816541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315411#discussion_r1617965524
X-GitHub-Login: eclairevoyant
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

> That's why I'd prefer we use a well defined class like `[:space:]`

It's [not well-defined](https://pubs.opengroup.org/onlinepubs/9699919799/basedefs/V1_chap09.html#tag_09_04
), that's precisely the issue ;)

> A character class expression shall represent the union of two sets:
>
> * The set of single characters that belong to the character class, as defined in the `LC_CTYPE` category in the current locale.
>
> * An unspecified set of multi-character collating elements.
