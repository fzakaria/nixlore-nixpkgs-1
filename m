From: "Lilacious" <Lilacious@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] explo: init at 1.0.1
Date: Tue, 08 Jul 2025 13:27:20 +0000
Message-ID: <421299.rc2192534594@nixpkgs.nixlore.dev>
In-Reply-To: <421299.rc2191395967@nixpkgs.nixlore.dev>
References: <421299@nixpkgs.nixlore.dev> <421299.rc2191395967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421299#discussion_r2192534594
X-GitHub-Login: Lilacious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/explo/package.nix b/pkgs/by-name/ex/explo/package.nix
> @@ -0,0 +1,53 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  versionCheckHook,
> +  nix-update-script,
> +  # workaround hardcoded .env path
> +  env-dir ? "/var/lib/explo/.env",

Explo is meant to run as a service, so I thought it might be better to put the env file there as opposed to the working directory.
