From: "OleMussmann" <OleMussmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nps: init at 0.2.9
Date: Sun, 26 Jan 2025 21:56:40 +0000
Message-ID: <376969.rc1929880539@nixpkgs.nixlore.dev>
In-Reply-To: <376969.rc1929810419@nixpkgs.nixlore.dev>
References: <376969@nixpkgs.nixlore.dev> <376969.rc1929810419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376969#discussion_r1929880539
X-GitHub-Login: OleMussmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/np/nps/package.nix b/pkgs/by-name/np/nps/package.nix
> @@ -0,0 +1,39 @@
> +{ lib, pkgs, fetchFromGitHub, rustPlatform }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "nps";
> +  version = "0.2.7";
> +  cargoLock.lockFile = src + "/Cargo.lock";

Thanks for the heads-up @FliegendeWurst , makes sense. The `package.nix` uses `cargoHash` now. This requirement is not explicitly mentioned in the [rust section](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md) of the documentation, would it make sense to add that?

I'm not sure if IFD is only an issue in the `package.nix` or also in the project flake, so I also threw out `oxalica` from the `nps` package. They seem to IFD as well and it's not actually needed for development. Therefore the update to v0.2.8.
