From: "Rua" <Rua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/systemd-resolved: add mDNS support option, open firewall
Date: Fri, 21 Feb 2025 16:14:48 +0000
Message-ID: <383973.rc1965796655@nixpkgs.nixlore.dev>
In-Reply-To: <383973.rc1965742564@nixpkgs.nixlore.dev>
References: <383973@nixpkgs.nixlore.dev> <383973.rc1965742564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383973#discussion_r1965796655
X-GitHub-Login: Rua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
> @@ -11,18 +11,68 @@ let
> [...]
> -    ${optionalString (cfg.fallbackDns != null) "FallbackDNS=${concatStringsSep " " cfg.fallbackDns}"}
> -    ${optionalString (cfg.domains != [ ]) "Domains=${concatStringsSep " " cfg.domains}"}
> -    LLMNR=${cfg.llmnr}
> -    DNSSEC=${cfg.dnssec}
> -    DNSOverTLS=${cfg.dnsovertls}
> -    ${config.services.resolved.extraConfig}
> -  '';
> +  zeroConfOpts =

Do you mean to split them up into two separate values? `zeroConfOpts` is used for both.
