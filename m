From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrayUtilities: init
Date: Sat, 17 May 2025 19:59:56 +0000
Message-ID: <385960.rc2094199213@nixpkgs.nixlore.dev>
In-Reply-To: <385960.r2848384771@nixpkgs.nixlore.dev>
References: <385960@nixpkgs.nixlore.dev> <385960.r2848384771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385960#discussion_r2094199213
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/arrayUtilities/getMapKeys/getMapKeys.bash b/pkgs/build-support/setup-hooks/arrayUtilities/getMapKeys/getMapKeys.bash
> @@ -0,0 +1,40 @@
> [...]
> +
> +  if ! isDeclaredMap "${!inputMapRef}"; then
> +    nixErrorLog "first arugment inputMapRef must be an associative array reference"
> +    exit 1
> +  elif ! isDeclaredArray "${!outputArrRef}"; then
> +    nixErrorLog "second arugment outputArrRef must be an array reference"
> +    exit 1
> +  fi

I'd argue that it should be OK to pass a yet undefined name as output, which will then become an array. We do that in various stdenv functions.
