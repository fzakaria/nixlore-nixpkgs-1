From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/selinux: init
Date: Tue, 08 Apr 2025 05:10:15 +0000
Message-ID: <396177.rc2032391498@nixpkgs.nixlore.dev>
In-Reply-To: <396177.patch.394ec3e8b8a6@nixpkgs.nixlore.dev>
References: <396177@nixpkgs.nixlore.dev> <396177.patch.394ec3e8b8a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396177#discussion_r2032391498
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/selinux.nix b/nixos/modules/security/selinux.nix
> @@ -0,0 +1,119 @@
> [...]
> +      kernelParams = [ "security=selinux" ];
> +    };
> +
> +    system.activationScripts.selinux = {
> +      deps = [ "etc" ];
> +      text = ''
> +        install -d -m0755 /var/lib/selinux
> +        cmd="${lib.getExe' pkgs.policycoreutils "semodule"} -s ${cfg.type} -i ${cfg.policy}/*.pp"

Probably could use some escapeShellArg here on all of the configurable options.
