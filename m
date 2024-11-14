From: "sebaszv" <sebaszv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsets: add `flattenAttrs` function
Date: Thu, 14 Nov 2024 02:25:03 +0000
Message-ID: <354874.rc1841472739@nixpkgs.nixlore.dev>
In-Reply-To: <354874.rc1838498499@nixpkgs.nixlore.dev>
References: <354874@nixpkgs.nixlore.dev> <354874.rc1838498499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354874#discussion_r1841472739
X-GitHub-Login: sebaszv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -823,6 +823,57 @@ rec {
> [...]
> +  */
> +  flattenAttrs = attrs:
> +    let
> +      op = acc: n:
> +        let
> +          v = attrs.${n};
> +          x =
> +            if (lib.isAttrs v)

How would you recommend making this change or writing this? Have be a parameter? I have seen it around in some other functions, but am not too familiar. Sounds good to me.

Reading back, I believe this ties into the other comment left below with having an injectable function. Seeing as this is likely mostly going to be rewritten, I'll keep this in mind for that.
