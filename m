From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrayUtilities: init
Date: Wed, 11 Jun 2025 16:49:25 +0000
Message-ID: <385960.rc2140656902@nixpkgs.nixlore.dev>
In-Reply-To: <385960.rc2140608502@nixpkgs.nixlore.dev>
References: <385960@nixpkgs.nixlore.dev> <385960.rc2140608502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385960#discussion_r2140656902
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/arrayUtilities/getMapKeys/getMapKeys.bash b/pkgs/build-support/setup-hooks/arrayUtilities/getMapKeys/getMapKeys.bash
> @@ -0,0 +1,36 @@
> [...]
> +
> +  if ! isDeclaredMap "${!inputMapRef}"; then
> +    nixErrorLog "first arugment inputMapRef must be an associative array reference"
> +    exit 1
> +  elif ! isDeclaredArray "${!outputArrRef}"; then
> +    nixErrorLog "second arugment outputArrRef must be an array reference"
> +    exit 1
> +  fi

Good catch with the argument misspelling! Wonder why my spell-checker didn't catch that...

I chose "array" to refer to "indexed array" and "map" to refer to "associative array" since they're shorter. I'll update the relevant strings (and comments) throughout to use indexed/associative array.

To clarify, are you okay with using "array" as shorthand for "indexed array" and "map" as shorthand for "associative array" in function names? I worry using the full name would make the function names too long or unwieldy.
