From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd-stage-1: Do not run code from stage 2 until it's actually time to switch-root.
Date: Mon, 11 Nov 2024 10:50:42 +0000
Message-ID: <355166.rc1836468762@nixpkgs.nixlore.dev>
In-Reply-To: <355166.rc1836381389@nixpkgs.nixlore.dev>
References: <355166@nixpkgs.nixlore.dev> <355166.rc1836381389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355166#discussion_r1836468762
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chroot-realpath/package.nix b/pkgs/by-name/ch/chroot-realpath/package.nix
> @@ -0,0 +1,21 @@
> [...]
> +let
> +  cargo = builtins.fromTOML (builtins.readFile ./Cargo.toml);
> +in
> +rustPlatform.buildRustPackage {
> +  pname = cargo.package.name;
> +  version = cargo.package.version;
> +
> +  src = ./.;

This is why I wanted to use filesets but we're not allowed :( I'll move things to `src`
