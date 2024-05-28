From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.strings: add `trim`
Date: Tue, 28 May 2024 19:49:17 +0000
Message-ID: <315411.rc1617816541@nixpkgs.nixlore.dev>
In-Reply-To: <315411.patch.aad87c2aa8d0@nixpkgs.nixlore.dev>
References: <315411@nixpkgs.nixlore.dev> <315411.patch.aad87c2aa8d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315411#discussion_r1617816541
X-GitHub-Login: infinisil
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

It would be good to be more specific here. You could mention that it uses [`builtins.match`](https://nix.dev/manual/nix/2.18/language/builtins.html?highlight=builtins.match#builtins-match) underneath, though digging down into what it uses for `[:space:]` makes me believe that it might be dependent on the `LC_CTYPE` env var, which would be bad..
