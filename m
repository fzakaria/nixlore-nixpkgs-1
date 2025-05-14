From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Wed, 14 May 2025 06:30:17 +0000
Message-ID: <406825.rc2088149719@nixpkgs.nixlore.dev>
In-Reply-To: <406825.rc2088056341@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.rc2088056341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2088149719
X-GitHub-Login: Mic92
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

> > Relying on github actions is actually a big win over what we had before because we can now also easier test different architectures in parallel with this feature. This would usually than require more than 4 x 16G RAM to reproduce locally if you test all 4 systems we officially support.
> 
> Right, but you’d still need remote builders for the other three architectures. 😉

nix-community give those away for known members in the community and I often see now nixpkgs-review that tests multiple systems in parallel.
