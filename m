From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] testers.testEqualArrayOrMap: init
Date: Fri, 07 Mar 2025 22:52:20 +0000
Message-ID: <383214.rc1985814651@nixpkgs.nixlore.dev>
In-Reply-To: <383214.patch.40019a5e1477@nixpkgs.nixlore.dev>
References: <383214@nixpkgs.nixlore.dev> <383214.patch.40019a5e1477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383214#discussion_r1985814651
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/testEqualArrayOrMap/assert-equal-array.sh b/pkgs/build-support/testers/testEqualArrayOrMap/assert-equal-array.sh
> @@ -0,0 +1,71 @@
> +# shellcheck shell=bash
> +
> +# Tests if an array is declared.
> +isDeclaredArray() {
> +  # shellcheck disable=SC2034
> +  local -nr arrayRef="$1" && [[ ${!arrayRef@a} =~ a ]]

`!` is dereferencing the nameref
`@a` gives the type
`=~ a` tests for arrayness, while ignoring other flags like readonly or global or whatnot.
