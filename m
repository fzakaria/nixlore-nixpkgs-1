From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] testers.testEqualArrayOrMap: init
Date: Fri, 07 Mar 2025 22:55:41 +0000
Message-ID: <383214.rc1985816742@nixpkgs.nixlore.dev>
In-Reply-To: <383214.patch.40019a5e1477@nixpkgs.nixlore.dev>
References: <383214@nixpkgs.nixlore.dev> <383214.patch.40019a5e1477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383214#discussion_r1985816742
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/testEqualArrayOrMap/assert-equal-array.sh b/pkgs/build-support/testers/testEqualArrayOrMap/assert-equal-array.sh
> @@ -0,0 +1,71 @@
> [...]
> +
> +  local -i idx=0
> +  local expectedValue
> +  local actualValue
> +
> +  # We iterate so long as at least one array has indices we've not considered.
> +  # This means that `idx` is a valid index to *at least one* of the arrays.
> +  for ((idx = 0; idx < expectedLength || idx < actualLength; idx++)); do

special bash syntax for C-style for loop
