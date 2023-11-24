From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.meta: Avoid attrset allocation in platformMatch
Date: Fri, 24 Nov 2023 18:38:14 +0000
Message-ID: <269637.rc1404587211@nixpkgs.nixlore.dev>
In-Reply-To: <269637.patch.4b4d4138177f@nixpkgs.nixlore.dev>
References: <269637@nixpkgs.nixlore.dev> <269637.patch.4b4d4138177f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269637#discussion_r1404587211
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta.nix b/lib/meta.nix
> @@ -83,14 +88,21 @@ rec {
> [...]
> +    # Check with simple string comparison if elem was a string.
> +    #
> +    # The majority of comparisons done with this function will be against meta.platforms
> +    # which contains a simple platform string.
> +    #
> +    # Avoiding an attrset allocation results in significant  performance gains (~2-30) across the board in OfBorg
> +    # because this is a hot path for nixpkgs.
> +    if isString elem then elem == platform.system

Needs to handle `system` not existing. This now fails when it worked before:

```
nix-repl> meta.platformMatch {} "test"
error: attribute 'system' missing
```

And please add this as a test case.
