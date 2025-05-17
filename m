From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrayUtilities: init
Date: Sat, 17 May 2025 20:12:41 +0000
Message-ID: <385960.rc2094201011@nixpkgs.nixlore.dev>
In-Reply-To: <385960.patch.38a823246126@nixpkgs.nixlore.dev>
References: <385960@nixpkgs.nixlore.dev> <385960.patch.38a823246126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385960#discussion_r2094201011
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/arrayUtilities/sortArray/sortArray.bash b/pkgs/build-support/setup-hooks/arrayUtilities/sortArray/sortArray.bash
> @@ -0,0 +1,43 @@
> [...]
> +  local -a sortedArr=()
> +
> +  # Guard on the length of the input array, as empty array will expand to nothing, but printf will still see it as an argument,
> +  # producing an empty string.
> +  if ((${#inputArrRef[@]} > 0)); then
> +    # NOTE from sort manpage: The locale specified by the environment affects sort order. Set LC_ALL=C to get the
> +    # traditional sort order that uses native byte values.
> +    mapfile -d $'\0' -t sortedArr < <(printf '%s\0' "${inputArrRef[@]}" | LC_ALL=C sort --stable --zero-terminated)

This looks magic enough that it warrants a helper function :)
