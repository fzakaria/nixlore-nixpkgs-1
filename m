From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] lib.fetchers: add hash-normalization helpers
Date: Sun, 15 Sep 2024 13:41:49 +0000
Message-ID: <342072.rc1760050873@nixpkgs.nixlore.dev>
In-Reply-To: <342072.patch.09eb3c64e802@nixpkgs.nixlore.dev>
References: <342072@nixpkgs.nixlore.dev> <342072.patch.09eb3c64e802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342072#discussion_r1760050873
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fetchers.nix b/lib/fetchers.nix
> @@ -14,4 +14,41 @@
>      "NIX_SSL_CERT_FILE"
>    ];
>  
> +  /**
> +    Wraps a function which accepts `outputHash{,Algo}` into one which accepts `hash` or `sha{1,256,512}`
> +  */
> +  normalizeHashes = {

I probably shouldn't invite the bikeshedding, but
```suggestion
  withNormalizedHashes = {
```
might be a more-consistent name: I'd expect `normalizeHashes` to transform an attrset rather than a function.
