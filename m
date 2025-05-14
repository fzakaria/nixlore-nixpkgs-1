From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Wed, 14 May 2025 17:56:58 +0000
Message-ID: <406825.rc2089464942@nixpkgs.nixlore.dev>
In-Reply-To: <406825.rc2088056341@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.rc2088056341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2089464942
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/release-checks.nix b/ci/eval/release-checks.nix
> @@ -0,0 +1,127 @@
> [...]
> +        echo "The offending paths: $conflictingPaths"
> +        exit 1
> +      fi
> +
> +      touch "$out"
> +    '';
> +
> +    attrpathsPurity = runCommand "attrpaths-purity-check" { } ''

> Or we could even just do the additional release checks stuff in one additional job, making it complete slower but use less concurrency, if that ends up seeming like the better trade‐off.

Regarding "trade-off": I think a good guideline is:
- Make the main eval job as fast as possible from start to finish (which then allows nixpkgs-review to start)
- Try to keep all other workflows faster than the main eval job.

As long as a job finishes before main eval, it's never going to block anything, because eval is taking longer anyway. But as soon as I have to wait even more than just for main eval, then it starts to become annoying.
