From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Wed, 14 May 2025 06:51:19 +0000
Message-ID: <406825.rc2088183445@nixpkgs.nixlore.dev>
In-Reply-To: <406825.rc2088056341@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.rc2088056341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2088183445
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

Yeah, I didn't test it, so I can't tell which step takes how much time. If a split into two parallel jobs is enough, even better.

If we run everything after main eval has finished, we still make the start-to-finish time slower.

> that doing such a thing is likely bad due to concurrent job limits/our runner allocation limit(s).

In theory, yes. But have we hit that limit, yet? I think we shouldn't optimize for that, before we hit a problem here.

Or, let me put it differently: If we introduce an arbitrary dependency ("run release checks after main eval"), then we will wait longer **for sure**. If we run things in parallel we might finish faster - or we might wait longer, because of runner availability. In the end, it doesn't matter. But if we don't force those jobs to run serially, then GHA has the chance to run it more efficiently for us.

We also have other things that we can do to limit the number of concurrent runners in use. One low hanging fruit... we need concurrency groups / job cancelling. Right now, when you make changes to a PR, the old pipelines still keep running. So we actually have quite a few more eval jobs running in parallel than we need to at any time, I'm pretty sure.

Another idea worth investigating: Are runner allocation limits depending on the platform requested? If so, it could help to run main eval on `-arm` as we do right now, but run release checks on the regular x86.

All of that are only ideas for later, though, if it really turns out to be a problem that way. But i really think we should not waste **any** time start-to-finish.
