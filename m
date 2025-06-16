From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steel: fix update script
Date: Mon, 16 Jun 2025 13:01:28 +0000
Message-ID: <416942.rc2149957029@nixpkgs.nixlore.dev>
In-Reply-To: <416942.rc2149033355@nixpkgs.nixlore.dev>
References: <416942@nixpkgs.nixlore.dev> <416942.rc2149033355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416942#discussion_r2149957029
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steel/package.nix b/pkgs/by-name/st/steel/package.nix
> @@ -11,26 +11,23 @@
> [...]
> +  nix-update-script,
>    includeLSP ? true,
>    includeForge ? true,
>  }:
>  rustPlatform.buildRustPackage {
>    pname = "steel";
> -  version = "0.6.0-unstable-2025-04-17";
> +  version = "0-unstable-2025-06-15";

I told them to remove the complicated update script and just use `nix-update-script` with `--version=branch` (https://github.com/NixOS/nixpkgs/pull/416942#discussion_r2148235483). This indeed does not preserve the version in Cargo.toml but I don't think it's worth it to parse the Cargo.toml inside of an update script only to find a version which isn't even tagged in git
