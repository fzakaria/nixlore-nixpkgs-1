From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/grub: add new implementation of `install-grub.pl`
Date: Tue, 03 Dec 2024 00:15:54 +0000
Message-ID: <317026.rc1866792202@nixpkgs.nixlore.dev>
In-Reply-To: <317026.patch.26a858c1c37c@nixpkgs.nixlore.dev>
References: <317026@nixpkgs.nixlore.dev> <317026.patch.26a858c1c37c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317026#discussion_r1866792202
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/install-grub-ng/package.nix b/pkgs/by-name/in/install-grub-ng/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  btrfs-progs,
> +  util-linux,
> +
> +  distroName ? "NixOS",
> +}:
> +rustPlatform.buildRustPackage {
> +  pname = "install-grub";
> +  version = "0.1.0";

I generally like to do this without duplicating the info:
```suggestion
let
  inherit (lib.importTOML ./Cargo.toml) package;
in
rustPlatform.buildRustPackage {
  pname = package.name;
  inherit (package) version;
```
