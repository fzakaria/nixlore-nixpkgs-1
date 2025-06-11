From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrayUtilities: init
Date: Wed, 11 Jun 2025 17:04:26 +0000
Message-ID: <385960.rc2140682544@nixpkgs.nixlore.dev>
In-Reply-To: <385960.rc2140608502@nixpkgs.nixlore.dev>
References: <385960@nixpkgs.nixlore.dev> <385960.rc2140608502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385960#discussion_r2140682544
X-GitHub-Login: wolfgangwalther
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

> To clarify, are you okay with using "array" as shorthand for "indexed array" and "map" as shorthand for "associative array" in function names? I worry using the full name would make the function names too long or unwieldy.

Yes, when contrasted with "map", just "array" is fine for me.  I briefly considered whether we could use the terms "map" and "list"... but wasn't sure about deviating that much from bash. Although, if you preferred that for clarity, I wouldn't object.

My concern was only about contrasting "associative array" with just "array".
