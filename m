From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: add `types.pathWith`
Date: Sat, 15 Feb 2025 02:02:37 +0000
Message-ID: <373287.rc1956985077@nixpkgs.nixlore.dev>
In-Reply-To: <373287.rc1956945104@nixpkgs.nixlore.dev>
References: <373287@nixpkgs.nixlore.dev> <373287.rc1956945104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373287#discussion_r1956985077
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -566,21 +566,42 @@ rec {
> [...]
> +      inStore = true;
>      };
>  
> +    pathWith = {
> +      inStore ? null,
> +      absolute ? null,
> +    }:
> +      throwIf (inStore != null && absolute != null && inStore && !absolute) "In pathWith, inStore means the path must be absolute" mkOptionType {

We can. I avoided that because every time I see it, I assume somebody was being silly and could have just written `inStore && !absolute` instead.

So I have a slight preference for writing it this way (IMO, it reminds the reader that these values can be `null`), but am happy to change it if you still prefer.
