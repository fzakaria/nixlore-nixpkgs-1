From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] testers.testEqualArrayOrMap: init
Date: Fri, 07 Mar 2025 23:00:13 +0000
Message-ID: <383214.rc1985822060@nixpkgs.nixlore.dev>
In-Reply-To: <383214.patch.40019a5e1477@nixpkgs.nixlore.dev>
References: <383214@nixpkgs.nixlore.dev> <383214.patch.40019a5e1477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383214#discussion_r1985822060
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/testEqualArrayOrMap/assert-equal-array.sh b/pkgs/build-support/testers/testEqualArrayOrMap/assert-equal-array.sh
> @@ -0,0 +1,71 @@
> [...]
> +    nixErrorLog "usage: assertEqualArray expectedArrayRef actualArrayRef"
> +    exit 1
> +  fi
> +
> +  local -nr expectedArrayRef="$1"
> +  local -nr actualArrayRef="$2"
> +
> +  if ! isDeclaredArray "${!expectedArrayRef}"; then

The `!` dereferences the nameref so that the caller doesn't get a nameref of a nameref.
