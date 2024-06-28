From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/suricata: init module
Date: Fri, 28 Jun 2024 19:31:21 +0000
Message-ID: <313671.rc1659230691@nixpkgs.nixlore.dev>
In-Reply-To: <313671.patch.c3a7e7be4170@nixpkgs.nixlore.dev>
References: <313671@nixpkgs.nixlore.dev> <313671.patch.c3a7e7be4170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313671#discussion_r1659230691
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/suricata/default.nix b/nixos/modules/services/networking/suricata/default.nix
> @@ -0,0 +1,222 @@
> [...]
> +, pkgs
> +, lib
> +, ...
> +}: let
> +  cfg = config.services.suricata;
> +  pkg = cfg.package;
> +  yaml = pkgs.formats.yaml { };
> +  inherit (lib) mkOption types;

As a matter of  preference, you should choose between either gather all `lib.XYZ` around the code here, or remove this line and use `lib.XYZ` around the code.

But this is personal TOC, I will not enforce.
