From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] lib.fetchers: add hash-normalization helpers
Date: Sun, 15 Sep 2024 15:06:15 +0000
Message-ID: <342072.rc1760069476@nixpkgs.nixlore.dev>
In-Reply-To: <342072.rc1760065816@nixpkgs.nixlore.dev>
References: <342072@nixpkgs.nixlore.dev> <342072.rc1760065816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342072#discussion_r1760069476
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fetchers.nix b/lib/fetchers.nix
> @@ -14,4 +14,60 @@
> [...]
> +  */
> +  normalizeHashes = {
> +    hashes ? [ "sha256" "sha512" ]
> +  }: args:
> +    with builtins; with lib;
> +    let
> +      hNames = [ "hash" ] ++ hashes;
> +      hAttrs = genAttrs hNames (const {});

`hashTypes` is indeed a better name; however, it is a list of attr names, so `sri` would need to be `hash` (since that's how it appears in attrsets) or we should rework some of the logic around that.

I made it implicitly present, since `normalizeHashes` has special logic for it... and writing `hashTypes = [ "hash" ... ];` would be quite silly.  Not to mention we are trying to deprecate the non-`hash` cases, so making it optional seems odd in that regard.
