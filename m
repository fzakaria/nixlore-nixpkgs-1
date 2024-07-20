From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] FreeBSD stdenv: re-init
Date: Sat, 20 Jul 2024 15:37:38 +0000
Message-ID: <328582.rc1685472766@nixpkgs.nixlore.dev>
In-Reply-To: <328582.rc1685357516@nixpkgs.nixlore.dev>
References: <328582@nixpkgs.nixlore.dev> <328582.rc1685357516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328582#discussion_r1685472766
X-GitHub-Login: rhelmot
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

This is a question for someone who actually understands the hydra configuration or knows how to reverse engineer it!
