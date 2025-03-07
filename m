From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] testers.testEqualArrayOrMap: init
Date: Fri, 07 Mar 2025 23:12:37 +0000
Message-ID: <383214.rc1985830365@nixpkgs.nixlore.dev>
In-Reply-To: <383214.patch.40019a5e1477@nixpkgs.nixlore.dev>
References: <383214@nixpkgs.nixlore.dev> <383214.patch.40019a5e1477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383214#discussion_r1985830365
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/testEqualArrayOrMap/assert-equal-map.sh b/pkgs/build-support/testers/testEqualArrayOrMap/assert-equal-map.sh
> @@ -0,0 +1,102 @@
> [...]
> +  local actualKey
> +  local actualValue
> +
> +  # We iterate so long as at least one map has keys we've not considered.
> +  while ((expectedKeyIdx < expectedLength || actualKeyIdx < actualLength)); do
> +    # Update values for variables which are still in range/valid.
> +    if ((expectedKeyIdx < expectedLength)); then
> +      expectedKey="${sortedExpectedKeys["$expectedKeyIdx"]}"

We shouldn't need the string expansion for the index
