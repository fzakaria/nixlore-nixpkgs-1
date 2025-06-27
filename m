From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: nixos/openthread-border-router
Date: Fri, 27 Jun 2025 01:13:10 +0000
Message-ID: <417435.rc2170423548@nixpkgs.nixlore.dev>
In-Reply-To: <417435.patch.5b7f9958a9d0@nixpkgs.nixlore.dev>
References: <417435@nixpkgs.nixlore.dev> <417435.patch.5b7f9958a9d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417435#discussion_r2170423548
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openthread-border-router/package.nix b/pkgs/by-name/op/openthread-border-router/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +  settingsPath ? "/var/lib/thread",
> +  ...
> +}:
> +
> +buildNpmPackage rec {
> +  pname = "openthread-border-router";
> +  version = "20250618";
> +  npmDepsHash = "sha256-7UVfPICyIbHEClpr3p7eDR46OUzS8mVf6P7phnDpVLk=";

It is common to put this after src, because that better reflects the order of things, that you require src before you can lock npm deps.
