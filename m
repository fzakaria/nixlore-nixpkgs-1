From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Wed, 14 May 2025 06:12:10 +0000
Message-ID: <406825.rc2088121550@nixpkgs.nixlore.dev>
In-Reply-To: <406825.rc2088056341@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.rc2088056341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2088121550
X-GitHub-Login: winterqt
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

I’m not sure I follow, wouldn’t all of the issues be fixed by that second push? That is:
1. user opens PR
2. eval runs
3. user runs nixpkgs-review
4. user pushes fixes to broken packages
5. ???
6. merge

Is this what you’re saying (you don’t want people to have to wait longer to find out what to fix), or are you saying that steps 2-4 are repeated since stuff may keep breaking and the user may have to keep pushing?<hr>How about running it as a separate job on new commits to the branches, reusing the first eval output to not block nixpkgs-review or mess with our concurrency too much?
