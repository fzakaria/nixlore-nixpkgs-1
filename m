From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/selinux: init
Date: Mon, 07 Apr 2025 17:17:26 +0000
Message-ID: <396177.rc2031677815@nixpkgs.nixlore.dev>
In-Reply-To: <396177.rc2030517726@nixpkgs.nixlore.dev>
References: <396177@nixpkgs.nixlore.dev> <396177.rc2030517726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396177#discussion_r2031677815
X-GitHub-Login: RossComputerGuy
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

The way I've thought about doing it is having a file cache the command which will run. If the contents of the file matches the command which will run then it doesn't run it. But if the contents don't match then it does run and updates the file.
