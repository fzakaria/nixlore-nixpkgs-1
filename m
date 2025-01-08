From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] testers.testBuildFailure: fix structuredAttrs support
Date: Wed, 08 Jan 2025 18:57:37 +0000
Message-ID: <371337.rc1907663782@nixpkgs.nixlore.dev>
In-Reply-To: <371337.patch.40a6c466fcb8@nixpkgs.nixlore.dev>
References: <371337@nixpkgs.nixlore.dev> <371337.patch.40a6c466fcb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371337#discussion_r1907663782
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/expect-failure.sh b/pkgs/build-support/testers/expect-failure.sh
> @@ -34,19 +34,29 @@ echo "testBuildFailure: Original builder produced exit code: $r"
>  
>  # -----------------------------------------
>  # Write the build log to the default output
> +
> +# Source structured attrs and stdenv setup,
> +# as per nixpkgs/pkgs/stdenv/generic/default-builder.sh
> +#
> +# We need this so that we can read $outputs when `__structuredAttrs` is enabled

```suggestion

# Source structured attrs as per nixpkgs/pkgs/stdenv/generic/default-builder.sh.
#
# We need this so that we can read $outputs when `__structuredAttrs` is enabled.
```
