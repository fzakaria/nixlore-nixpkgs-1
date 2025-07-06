From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm.fetchDeps: ensure consistent permissions, add versioning
Date: Sun, 06 Jul 2025 17:38:45 +0000
Message-ID: <422975.rc2188489349@nixpkgs.nixlore.dev>
In-Reply-To: <422975.patch.71e3980f188d@nixpkgs.nixlore.dev>
References: <422975@nixpkgs.nixlore.dev> <422975.patch.71e3980f188d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422975#discussion_r2188489349
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/fetch-deps/default.nix b/pkgs/development/tools/pnpm/fetch-deps/default.nix
> @@ -22,6 +22,15 @@ in
> [...]
> +      # This is the version of the fetchDeps script.
> +      # New bug fixes that would change the final hash must only affect a newer version,
> +      # hash of the same version must not change.
> +      # Users are expected to opt-in to newer versions by setting this argument.
> +      # Version history:
> +      # - 1: Initial version, nothing special
> +      # - 2: Ensure consistent permissions, fixes https://github.com/NixOS/nixpkgs/issues/422889
> +      version ? 1,

IMO, this should be set to some invalid value (i.e. `null`) and we should have an assertion that this must be set by the caller.

We would obviously update every occurrence of fetchDeps in nixpkgs accordingly here.

We can then use this same mechanism to deprecate and remove versions at some point.
