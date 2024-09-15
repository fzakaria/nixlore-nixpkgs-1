From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] lib.fetchers: add hash-normalization helpers
Date: Sun, 15 Sep 2024 15:22:51 +0000
Message-ID: <342072.rc1760079101@nixpkgs.nixlore.dev>
In-Reply-To: <342072.rc1760065816@nixpkgs.nixlore.dev>
References: <342072@nixpkgs.nixlore.dev> <342072.rc1760065816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342072#discussion_r1760079101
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

*nods.*  I still went with your parameter name though, and also did some minor refactoring which should hopefully make things more legible.

PS: Sorry, didn't mean to un-resolve it  :sweat:
