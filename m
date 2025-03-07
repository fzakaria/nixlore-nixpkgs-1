From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] testers.testEqualArrayOrMap: init
Date: Fri, 07 Mar 2025 23:09:41 +0000
Message-ID: <383214.rc1985828698@nixpkgs.nixlore.dev>
In-Reply-To: <383214.patch.40019a5e1477@nixpkgs.nixlore.dev>
References: <383214@nixpkgs.nixlore.dev> <383214.patch.40019a5e1477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383214#discussion_r1985828698
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/testEqualArrayOrMap/assert-equal-map.sh b/pkgs/build-support/testers/testEqualArrayOrMap/assert-equal-map.sh
> @@ -0,0 +1,102 @@
> [...]
> +
> +  # NOTE:
> +  # From the `sort` manpage: "The locale specified by the environment affects sort order. Set LC_ALL=C to get the
> +  # traditional sort order that uses native byte values."
> +  # We specify the environment variable in a subshell to avoid polluting the caller's environment.
> +
> +  local -a sortedExpectedKeys
> +  mapfile -d '' -t sortedExpectedKeys < <(printf '%s\0' "${!expectedMapRef[@]}" | LC_ALL=C sort --stable --zero-terminated)

`mapfile` is the underlying primitive for transforming stdin into an array.
`-t` strips trailing delimiters
`-d ''` means the NUL character 

`[@]` takes the nameref and makes bash treat it like an associative array
`!` means that the expansion of the associative array is done on its keys instead of its values
`printf '%s\0'` when applied to many arguments "maps" over them producing multiples
