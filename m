From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.opensprinkler-card: init at 1.13
Date: Fri, 11 Jul 2025 20:57:25 +0000
Message-ID: <424423.rc2201834393@nixpkgs.nixlore.dev>
In-Reply-To: <424423.patch.f30fb5a08869@nixpkgs.nixlore.dev>
References: <424423@nixpkgs.nixlore.dev> <424423.patch.f30fb5a08869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424423#discussion_r2201834393
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/opensprinkler-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/opensprinkler-card/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +let
> +  # Upstream does not version control a lockfile:
> +  # <https://github.com/rianadon/opensprinkler-card/issues/25>
> +  # This lockfile comes from <https://github.com/rianadon/opensprinkler-card/pull/26>
> +  packageLockJson = fetchurl {
> +    url = "https://raw.githubusercontent.com/rianadon/opensprinkler-card/be4424d92b6edbda2418ecb7462dc4c3fb8b5d13/package-lock.json";
> +    hash = "sha256-sEH9D5g9WQ6+qDGYGCAXteeylBJLb4XVgTMPCUAY5qo=";
> +  };

This is me trying to avoid vendoring a `package-lock.json` in nixpkgs.

Let me know if it would be better for me to just copy the file here.
