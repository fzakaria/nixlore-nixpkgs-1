From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] FreeBSD stdenv: re-init
Date: Sat, 20 Jul 2024 10:06:47 +0000
Message-ID: <328582.rc1685357516@nixpkgs.nixlore.dev>
In-Reply-To: <328582.patch.9dbd5a9a9db3@nixpkgs.nixlore.dev>
References: <328582@nixpkgs.nixlore.dev> <328582.patch.9dbd5a9a9db3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328582#discussion_r1685357516
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/freebsd/make-bootstrap-tools.nix b/pkgs/stdenv/freebsd/make-bootstrap-tools.nix
> @@ -0,0 +1,102 @@
> [...]
> +  let
> +    inherit (pkgs) runCommand lib;
> +    # splicing doesn't seem to work right here
> +    inherit (pkgs.buildPackages) nix rsync;
> +    pack-all =
> +      packCmd: name: pkgs: fixups:
> +      (runCommand name {
> +        requiredSystemFeatures = [ "recursive-nix" ];

same comment as before. this seems to require enabling `recursive-nix` in the daemon. is it enabled on hydra?
