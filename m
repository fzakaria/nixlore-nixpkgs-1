From: "TomMD" <TomMD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solana-agave: init at 2.1.21
Date: Mon, 21 Apr 2025 00:07:59 +0000
Message-ID: <394782.rc2051838322@nixpkgs.nixlore.dev>
In-Reply-To: <394782.rc2051356199@nixpkgs.nixlore.dev>
References: <394782@nixpkgs.nixlore.dev> <394782.rc2051356199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394782#discussion_r2051838322
X-GitHub-Login: TomMD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/solana-agave/package.nix b/pkgs/by-name/so/solana-agave/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +  llvmPackages,
> +}:
> +
> +let
> +  canRun = stdenv.hostPlatform.emulatorAvailable buildPackages;
> +  agave = "${stdenv.hostPlatform.emulator buildPackages} $out/bin/agave";
> +in
> +rustPlatform.buildRustPackage rec {

I've updated to remove rec and use finalAttrs.
