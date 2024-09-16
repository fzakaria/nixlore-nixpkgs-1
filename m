From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] lib.fetchers: add hash-normalization helpers
Date: Mon, 16 Sep 2024 09:00:50 +0000
Message-ID: <342072.rc1760776573@nixpkgs.nixlore.dev>
In-Reply-To: <342072.patch.09eb3c64e802@nixpkgs.nixlore.dev>
References: <342072@nixpkgs.nixlore.dev> <342072.patch.09eb3c64e802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342072#discussion_r1760776573
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fetchers.nix b/lib/fetchers.nix
> @@ -14,4 +14,59 @@
> [...]
> +
> +  /**
> +    Wraps a function which accepts `outputHash{,Algo}` into one which accepts `hash` or `sha{256,512}`
> +  */
> +  withNormalizedHashes = {
> +    hashTypes ? [ "sha256" ]
> +  }: fetcher:
> +    with builtins; with lib;

Also this
