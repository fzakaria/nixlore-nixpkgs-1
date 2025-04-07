From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/selinux: init
Date: Mon, 07 Apr 2025 10:47:48 +0000
Message-ID: <396177.rc2030980025@nixpkgs.nixlore.dev>
In-Reply-To: <396177.rc2030517726@nixpkgs.nixlore.dev>
References: <396177@nixpkgs.nixlore.dev> <396177.rc2030517726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396177#discussion_r2030980025
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/selinux.nix b/nixos/modules/security/selinux.nix
> @@ -0,0 +1,106 @@
> [...]
> +      kernelParams = [ "security=selinux" ];
> +    };
> +
> +    system.activationScripts.selinux = {
> +      deps = [ "etc" ];
> +      text = ''
> +        install -d -m0755 /var/lib/selinux
> +        ${lib.getExe' pkgs.policycoreutils "semodule"} -s ${cfg.type} -i ${cfg.policy}/*.pp

> Potentially looping over configured policies here? Is loading an already loaded module idempotent?

Yes, loading/installing policy modules is idempotent¹. I've done something similar [recently](https://github.com/sporyon/dotnix-core/blob/18eed96cfa5782cbce8619624689313b2f000542/nixosModules/selinux.nix#L112-L122). For this to become a generic solution, though, the main problem from my perspective would be that modules have to be installed in order. In my implementation, loading refpolicy first has been [hardcoded](https://github.com/sporyon/dotnix-core/blob/18eed96cfa5782cbce8619624689313b2f000542/nixosModules/selinux.nix#L56-L60), but modules should really be analyzed and sorted based on their requirements.

Also, a proper, generic solution should be capable to uninstall modules.

_¹) As it's quite a slow process, doing it only when needed seems preferable._
