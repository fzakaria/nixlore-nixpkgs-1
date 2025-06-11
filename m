From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrayUtilities: init
Date: Wed, 11 Jun 2025 16:20:34 +0000
Message-ID: <385960.rc2140608502@nixpkgs.nixlore.dev>
In-Reply-To: <385960.r2917913226@nixpkgs.nixlore.dev>
References: <385960@nixpkgs.nixlore.dev> <385960.r2917913226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385960#discussion_r2140608502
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

arugment spelling mistake is copied to other files as well:

```suggestion
  if ! isDeclaredMap "${!inputMapRef}"; then
    nixErrorLog "first argument inputMapRef must be an associative array reference"
    exit 1
  elif ! isDeclaredArray "${!outputArrRef}"; then
    nixErrorLog "second argument outputArrRef must be an indexed array reference"
    exit 1
  fi
```

I think we should call them "indexed arrays" with just "arrays" meaning both of them?

Aka, we can do "map" vs "array", but we should do "associative array" vs "indexed array".

(more of them in the same file, too - and probably other files as well, won't comment on each separately)
