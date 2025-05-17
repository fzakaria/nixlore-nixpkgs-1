From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrayUtilities: init
Date: Sat, 17 May 2025 20:01:03 +0000
Message-ID: <385960.rc2094199376@nixpkgs.nixlore.dev>
In-Reply-To: <385960.r2848384771@nixpkgs.nixlore.dev>
References: <385960@nixpkgs.nixlore.dev> <385960.r2848384771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385960#discussion_r2094199376
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/arrayUtilities/getMapKeys/getMapKeys.bash b/pkgs/build-support/setup-hooks/arrayUtilities/getMapKeys/getMapKeys.bash
> @@ -0,0 +1,40 @@
> [...]
> +    nixErrorLog "second arugment outputArrRef must be an array reference"
> +    exit 1
> +  fi
> +
> +  # shellcheck disable=SC2034
> +  local -a keys=("${!inputMapRef[@]}")
> +  local -a sortedKeys=()
> +  sortArray keys sortedKeys

With my previous comment applied to `sortArray` as well, we could remove the `local -a sortedKeys=()` here, because `sortArray` would do that for us.
