From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrayUtilities: init
Date: Mon, 09 Jun 2025 17:40:53 +0000
Message-ID: <385960.rc2136177042@nixpkgs.nixlore.dev>
In-Reply-To: <385960.rc2094199213@nixpkgs.nixlore.dev>
References: <385960@nixpkgs.nixlore.dev> <385960.rc2094199213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385960#discussion_r2136177042
X-GitHub-Login: ConnorBaker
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

In general, I feel that for strict, eager languages, function inputs should be checked. Additionally, I find Bash's scoping rules to be a foot-gun and want to minimize their impact, so I consistently use checks and ensure all variables have explicit scope (almost always local). I think that's doubly important for output-passing style and think that the explicit creation of arrays encourages thought about where variables are visible.
