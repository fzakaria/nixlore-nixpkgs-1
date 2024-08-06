From: "tembleking" <tembleking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig-cli-scanner: init at 1.13.2
Date: Tue, 06 Aug 2024 15:22:43 +0000
Message-ID: <332501.rc1705731897@nixpkgs.nixlore.dev>
In-Reply-To: <332501.rc1704975921@nixpkgs.nixlore.dev>
References: <332501@nixpkgs.nixlore.dev> <332501.rc1704975921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332501#discussion_r1705731897
X-GitHub-Login: tembleking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysdig-cli-scanner/package.nix b/pkgs/by-name/sy/sysdig-cli-scanner/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  stdenv,
> +  lib,
> +  fetchurl,
> +  makeWrapper,
> +}:
> +let
> +  versionMetadata = builtins.fromTOML (builtins.readFile ./sysdig-cli-scanner.versions.toml);
> +  fetchForSystem = versionMetadata.${stdenv.system} or (throw "unsupported system ${stdenv.system}");

Thank you!
