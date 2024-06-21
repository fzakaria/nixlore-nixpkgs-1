From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv/freebsd: revive
Date: Fri, 21 Jun 2024 07:01:20 +0000
Message-ID: <311795.rc1648504682@nixpkgs.nixlore.dev>
In-Reply-To: <311795.r2131922338@nixpkgs.nixlore.dev>
References: <311795@nixpkgs.nixlore.dev> <311795.r2131922338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311795#discussion_r1648504682
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/freebsd/bootstrap-files.nix b/pkgs/stdenv/freebsd/bootstrap-files.nix
> @@ -0,0 +1,105 @@
> [...]
> +    pkgs = pkgsCross.${system};
> +    pack-all =
> +      packCmd: name: pkgs: fixups:
> +      (runCommand name {
> +        requiredSystemFeatures = [ "recursive-nix" ];
> +      } ''
> +        nix_store=${lib.getBin buildPackages.nix}/bin/nix-store
> +        rsync=${lib.getExe buildPackages.rsync}

these can be added to `nativeBuildInputs` and then just can use the command name in the script rather than an env var.
