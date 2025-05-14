From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Wed, 14 May 2025 06:31:41 +0000
Message-ID: <406825.rc2088151647@nixpkgs.nixlore.dev>
In-Reply-To: <406825.rc2088056341@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.rc2088056341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2088151647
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

> It's not just for reviewers but also for contributors. It quite often happen that people open a pull request, than run nixpkgs-review only to find out that they need to fix more packages, which result in new changes to be pushed to a pull request. I don't want to double the time they need to wait in this case to get the new evaluation list.

Yes, exactly! I have been working hard lately to reduce eval time in the order of a few (1-2) minutes. And I still have ideas to reduce it by possibly one more minute - but doubling the whole time again feels really bad for DX.

> How about running it as a separate job on new commits to the branches, reusing the first eval output to not block nixpkgs-review or mess with our concurrency too much?

That sounds like it'd increase complexity of the workflow quite a bit. I'm not sure why all of the 4 steps need to run after each other, though. Why can they not run in parallel? It looks like you could almost add the tests attrpath (e.g. `eval.releaseChecks.attrpathsPurity`) to the job matrix (with a few small things to adjust like max-jobs etc.). Then, we'd spawn a lot more parallel jobs, but the time to finish should hopefully stay the same?
