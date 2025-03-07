From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] testers.testEqualArrayOrMap: init
Date: Fri, 07 Mar 2025 22:53:59 +0000
Message-ID: <383214.rc1985815706@nixpkgs.nixlore.dev>
In-Reply-To: <383214.patch.40019a5e1477@nixpkgs.nixlore.dev>
References: <383214@nixpkgs.nixlore.dev> <383214.patch.40019a5e1477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383214#discussion_r1985815706
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/testEqualArrayOrMap/assert-equal-array.sh b/pkgs/build-support/testers/testEqualArrayOrMap/assert-equal-array.sh
> @@ -0,0 +1,71 @@
> [...]
> +
> +  if ! isDeclaredArray "${!actualArrayRef}"; then
> +    nixErrorLog "second arugment actualArrayRef must be an array reference to a declared array"
> +    exit 1
> +  fi
> +
> +  local -ir expectedLength=${#expectedArrayRef[@]}
> +  local -ir actualLength=${#actualArrayRef[@]}

`-i` is integer
`-r` is readonly
`#` is the length of the array
