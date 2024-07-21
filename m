From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] FreeBSD stdenv: re-init
Date: Sun, 21 Jul 2024 09:14:41 +0000
Message-ID: <328582.rc1685691486@nixpkgs.nixlore.dev>
In-Reply-To: <328582.rc1685357516@nixpkgs.nixlore.dev>
References: <328582@nixpkgs.nixlore.dev> <328582.rc1685357516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328582#discussion_r1685691486
X-GitHub-Login: Mic92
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

We can figure this out later as of now bootstrap tarballs are downloaded from localhost. It shouldn't be a big problem to get this enabled in hydra eventually
