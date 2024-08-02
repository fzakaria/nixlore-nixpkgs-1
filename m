From: "midischwarz12" <midischwarz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/suricata: init module
Date: Fri, 02 Aug 2024 04:16:58 +0000
Message-ID: <313671.rc1701207389@nixpkgs.nixlore.dev>
In-Reply-To: <313671.patch.c3a7e7be4170@nixpkgs.nixlore.dev>
References: <313671@nixpkgs.nixlore.dev> <313671.patch.c3a7e7be4170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313671#discussion_r1701207389
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/suricata/default.nix b/nixos/modules/services/networking/suricata/default.nix
> @@ -0,0 +1,282 @@
> [...]
> +  lib,
> +  ...
> +}:
> +let
> +  cfg = config.services.suricata;
> +  pkg = cfg.package;
> +  yaml = pkgs.formats.yaml { };
> +  inherit (lib)

I like this `inherit` in the let expression instead of resorting to `with`. Very nice
