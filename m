From: "hauleth" <hauleth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ft: add systemd hardening helpers
Date: Tue, 13 Feb 2024 12:32:28 +0000
Message-ID: <288418.rc1487769976@nixpkgs.nixlore.dev>
In-Reply-To: <288418.rc1487747020@nixpkgs.nixlore.dev>
References: <288418@nixpkgs.nixlore.dev> <288418.rc1487747020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288418#discussion_r1487769976
X-GitHub-Login: hauleth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/systemd-harden.nix b/nixos/modules/security/systemd-harden.nix
> @@ -0,0 +1,115 @@
> [...]
> +
> +        ipSockets = lib.mkOption {
> +          type = types.bool;
> +          default = false;
> +          description = lib.mdDoc ''
> +          Allow using AF_INET and AF_INET6
> +          '';
> +        };

Personally I prefer these options to have meaningful names. I never really liked negated options and instead I prefer approach that is shown here - we have `enable` option and then we enable/disable features we do not want. So not everything will be `true` by default and not everything will be `false` by default, but rather the "inconsistent mix". But if the NixOS modules approach is to take only one of these routes, then I will oblige.
