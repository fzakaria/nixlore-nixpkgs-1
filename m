From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] testers.testBuildFailure: fix structuredAttrs support
Date: Mon, 06 Jan 2025 11:22:43 +0000
Message-ID: <371337.rc1904035259@nixpkgs.nixlore.dev>
In-Reply-To: <371337.patch.40a6c466fcb8@nixpkgs.nixlore.dev>
References: <371337@nixpkgs.nixlore.dev> <371337.patch.40a6c466fcb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371337#discussion_r1904035259
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/expect-failure.sh b/pkgs/build-support/testers/expect-failure.sh
> @@ -35,7 +35,28 @@ echo "testBuildFailure: Original builder produced exit code: $r"
> [...]
> +    __structuredAttrs=1
> +
> +    # Source the attr-vars
> +    if [ -e "${NIX_ATTRS_SH_FILE:-}" ]; then
> +        . "$NIX_ATTRS_SH_FILE"
> +    elif [ -f .attrs.sh ]; then
> +        . .attrs.sh
> +    fi

Is this reliably setup before running this script?

```suggestion
    if [ -e "$NIX_ATTRS_SH_FILE" ]; then
        . "$NIX_ATTRS_SH_FILE"
    fi
```

----

Or even?
```suggestion
    . "$NIX_ATTRS_SH_FILE"
```
