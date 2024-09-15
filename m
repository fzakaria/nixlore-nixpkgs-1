From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] lib.fetchers: add hash-normalization helpers
Date: Sun, 15 Sep 2024 22:02:01 +0000
Message-ID: <342072.rc1760354997@nixpkgs.nixlore.dev>
In-Reply-To: <342072.patch.09eb3c64e802@nixpkgs.nixlore.dev>
References: <342072@nixpkgs.nixlore.dev> <342072.patch.09eb3c64e802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342072#discussion_r1760354997
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fetchers.nix b/lib/fetchers.nix
> @@ -14,4 +14,59 @@
> [...]
>  
> +  /**
> +    Converts an attrset containing one of `hash`, `sha256` or `sha512`, into one containing `outputHash{,Algo}`.
> +
> +    All other attributes in the set remain as-is.
> +  */
> +  normalizeHashes = {
> +    hashTypes ? [ "sha256" "sha512" ],

Looking at it, the most common case in existing fetchers is
```suggestion
    hashTypes ? [ "sha256" ],
```

While being overly broad won't break anything, I don't think we should be (inadvertently?) adding support for more deprecated attributes; defaulting to `sha256` only will
- more often be the right thing to do;
- break loudly if `sha512` is missing.

PS: In fact, I did accidentally allow `sha512` in `fetchRepoProject` :sweat_smile:
