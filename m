From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] testers.testEqualArrayOrMap: init
Date: Fri, 07 Mar 2025 23:15:13 +0000
Message-ID: <383214.rc1985831656@nixpkgs.nixlore.dev>
In-Reply-To: <383214.patch.40019a5e1477@nixpkgs.nixlore.dev>
References: <383214@nixpkgs.nixlore.dev> <383214.patch.40019a5e1477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383214#discussion_r1985831656
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/testEqualArrayOrMap/assert-equal-map.sh b/pkgs/build-support/testers/testEqualArrayOrMap/assert-equal-map.sh
> @@ -0,0 +1,102 @@
> [...]
> +      actualKey="${sortedActualKeys["$actualKeyIdx"]}"
> +      actualValue="${actualMapRef["$actualKey"]}"
> +    fi
> +
> +    # In the case actualKeyIdx is valid and expectedKey comes after actualKey or expectedKeyIdx is invalid, actualMap
> +    # has an extra key relative to expectedMap.
> +    # NOTE: In Bash, && and || have the same precedence, so use the fact they're left-associative to enforce groups.
> +    if ((actualKeyIdx < actualLength)) && [[ $expectedKey > $actualKey ]] || ((expectedKeyIdx >= expectedLength)); then

TODO: Was there a thing about the right-hand argument to `||` sometimes being evaluated? Make sure that it short-circuit as expected.
