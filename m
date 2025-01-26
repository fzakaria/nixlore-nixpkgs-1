From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nps: init at 0.2.9
Date: Sun, 26 Jan 2025 22:00:05 +0000
Message-ID: <376969.rc1929880962@nixpkgs.nixlore.dev>
In-Reply-To: <376969.rc1929810419@nixpkgs.nixlore.dev>
References: <376969@nixpkgs.nixlore.dev> <376969.rc1929810419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376969#discussion_r1929880962
X-GitHub-Login: FliegendeWurst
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

Well, the Rust section carefully avoids IFD in the section about `Cargo.lock`, without ever mentioning the issue. Probably it would be good to update the documentation to be a bit more explicit.
