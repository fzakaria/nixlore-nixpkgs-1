From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trust-dns: 0.23.0 -> 0.24.0
Date: Tue, 19 Dec 2023 01:00:54 +0000
Message-ID: <263054.rc1430794651@nixpkgs.nixlore.dev>
In-Reply-To: <263054.patch.83bf3ed892ca@nixpkgs.nixlore.dev>
References: <263054@nixpkgs.nixlore.dev> <263054.patch.83bf3ed892ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263054#discussion_r1430794651
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/trust-dns.nix b/nixos/modules/services/networking/trust-dns.nix
> @@ -135,7 +135,7 @@ in
>            flags =  (lib.optional cfg.debug "--debug") ++ (lib.optional cfg.quiet "--quiet");
>            flagsStr = builtins.concatStringsSep " " flags;
>          in ''
> -          ${cfg.package}/bin/trust-dns --config ${configFile} ${flagsStr}
> +          ${cfg.package}/bin/${cfg.package.meta.mainProgram} --config ${configFile} ${flagsStr}

This could be simplifed to just use lib.getExe
