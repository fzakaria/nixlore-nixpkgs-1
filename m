From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trust-dns: rebrand as hickory-dns
Date: Sat, 21 Oct 2023 06:49:44 +0000
Message-ID: <262268.rc1367678875@nixpkgs.nixlore.dev>
In-Reply-To: <262268.patch.30e7ecd8d921@nixpkgs.nixlore.dev>
References: <262268@nixpkgs.nixlore.dev> <262268.patch.30e7ecd8d921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262268#discussion_r1367678875
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hickory-dns.nix b/nixos/modules/services/networking/hickory-dns.nix
> @@ -126,23 +135,23 @@ in
> [...]
>        serviceConfig = {
>          ExecStart =
>          let
>            flags =  (lib.optional cfg.debug "--debug") ++ (lib.optional cfg.quiet "--quiet");
>            flagsStr = builtins.concatStringsSep " " flags;
>          in ''
> -          ${cfg.package}/bin/trust-dns --config ${configFile} ${flagsStr}
> +          ${cfg.package}/bin/hickory-dns --config ${configFile} ${flagsStr}

without bumping the package version, this change doesn't work. 0.23.0 still ships only `bin/trust-dns` and not `bin/hickory-dns`. and 0.24.0 ships `bin/hickory-dns` only, without `bin/trust-dns`. so unless we want to introduce and leverage `meta.mainProgram`, there has to be a patch which simultaneously upgrades 0.23.0 -> 0.24.0 and changes the name here.
