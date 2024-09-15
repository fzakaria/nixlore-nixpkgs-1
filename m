From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] lib.fetchers: add hash-normalization helpers
Date: Sun, 15 Sep 2024 14:58:15 +0000
Message-ID: <342072.rc1760065816@nixpkgs.nixlore.dev>
In-Reply-To: <342072.patch.09eb3c64e802@nixpkgs.nixlore.dev>
References: <342072@nixpkgs.nixlore.dev> <342072.patch.09eb3c64e802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342072#discussion_r1760065816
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

```suggestion
    hashTypes ? [ "sri" "sha256" "sha512" ]
  }: args:
    with builtins; with lib;
    let
      hAttrs = genAttrs hashTypes (const {});
```

Maybe better? (I changed "hash" to "sri")
