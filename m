From: "outfoxxed" <outfoxxed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acpid: refactor and add initrd support
Date: Tue, 09 Jan 2024 21:52:58 +0000
Message-ID: <277898.rc1446654862@nixpkgs.nixlore.dev>
In-Reply-To: <277898.rc1446644657@nixpkgs.nixlore.dev>
References: <277898@nixpkgs.nixlore.dev> <277898.rc1446644657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277898#discussion_r1446654862
X-GitHub-Login: outfoxxed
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

so would `initrdCfg` / `mainCfg` work? I'm not sure what to name the one under `config.services`.
