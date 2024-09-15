From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] lib.fetchers: add hash-normalization helpers
Date: Sun, 15 Sep 2024 15:10:40 +0000
Message-ID: <342072.rc1760071475@nixpkgs.nixlore.dev>
In-Reply-To: <342072.rc1760065816@nixpkgs.nixlore.dev>
References: <342072@nixpkgs.nixlore.dev> <342072.rc1760065816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342072#discussion_r1760071475
X-GitHub-Login: Aleksanaa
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

Oh, I got it, it's compatible with current `"hash"` attribute.
