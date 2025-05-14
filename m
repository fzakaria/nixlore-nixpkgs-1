From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Wed, 14 May 2025 12:21:50 +0000
Message-ID: <406825.rc2088811586@nixpkgs.nixlore.dev>
In-Reply-To: <406825.rc2088056341@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.rc2088056341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2088811586
X-GitHub-Login: emilazy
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

FWIW, splitting up the additional checks that aren’t required for the main eval output that `nixpkgs-review` uses seems fine to me. We can still avoid redundancy with the main eval job by having it do the same per‐system attrpath gathering stuff this is doing now. I just didn’t love the previous state where we had the same 4 jobs as currently, plus 4 extra that take twice as long. 8 jobs that all take the ~same amount of time as currently seems acceptable. Or we could even just do the additional release checks stuff in one additional job, making it complete slower but use less concurrency, if that ends up seeming like the better trade‐off.
