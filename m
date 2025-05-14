From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Wed, 14 May 2025 12:14:32 +0000
Message-ID: <406825.rc2088799216@nixpkgs.nixlore.dev>
In-Reply-To: <406825.rc2088056341@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.rc2088056341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2088799216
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

> How often did this actually happened in practice that accidentally depend on pkgs.path that justifies that we run every evaluation on every pull request twice?

I’ve seen it within the past few months.
