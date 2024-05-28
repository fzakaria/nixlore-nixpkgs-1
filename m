From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.strings: add `trim`
Date: Tue, 28 May 2024 23:09:45 +0000
Message-ID: <315411.rc1617980552@nixpkgs.nixlore.dev>
In-Reply-To: <315411.rc1617816541@nixpkgs.nixlore.dev>
References: <315411@nixpkgs.nixlore.dev> <315411.rc1617816541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315411#discussion_r1617980552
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

> Maybe let's start with: what are the main use cases for a trim function in nix? Then that should determine what subset of spaces we use here.

I believe 99% of the use will be removing leading/trailing ordinary spaces and newlines. So `[ \n]`.

> That, and (I haven't tested) since nix is not UTF-8 aware and only works with bytes, would have to see if a single character class can even match multiple bytes.

I agree there's likely little to no need to trim unicode whitespace. I think limiting ourselves to just ASCII is fine.

Perhaps `[ \t\r\n]`? Maybe nbsp too, though that probably isn't necessary.
