From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] FreeBSD stdenv: re-init
Date: Wed, 24 Jul 2024 16:17:36 +0000
Message-ID: <328582.rc1690100609@nixpkgs.nixlore.dev>
In-Reply-To: <328582.rc1685357516@nixpkgs.nixlore.dev>
References: <328582@nixpkgs.nixlore.dev> <328582.rc1685357516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328582#discussion_r1690100609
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

2 is assuredly not going to work since recursive-nix is required for not just `unpack.nar.xz` but also `bootstrap-tools.tar.xz`. I'd be interesting in doing some hacking on 1 if I could be given some pointers of where to start, but my favorite solution is still just enable recursive-nix in hydra.
