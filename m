From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acpid: refactor and add initrd support
Date: Tue, 09 Jan 2024 21:40:40 +0000
Message-ID: <277898.rc1446644657@nixpkgs.nixlore.dev>
In-Reply-To: <277898.patch.91654aa90672@nixpkgs.nixlore.dev>
References: <277898@nixpkgs.nixlore.dev> <277898.patch.91654aa90672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277898#discussion_r1446644657
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/acpid.nix b/nixos/modules/services/hardware/acpid.nix
> @@ -3,153 +3,189 @@
> [...]
> -            fn=$out/${name}
> -            echo "event=${handler.event}" > $fn
> -            echo "action=${pkgs.writeShellScriptBin "${name}.sh" handler.action }/bin/${name}.sh '%e'" >> $fn
> -          '';
> -        in concatStringsSep "\n" (mapAttrsToList f (canonicalHandlers // cfg.handlers))
> -      }
> +  stage1Cfg = config.boot.initrd.services.acpid;
> +  stage2Cfg = config.services.acpid;

This might be confusing as initrd has stage 1 and 2, too.
