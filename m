From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/selinux: init
Date: Tue, 08 Apr 2025 18:42:06 +0000
Message-ID: <396177.rc2033833926@nixpkgs.nixlore.dev>
In-Reply-To: <396177.rc2032400740@nixpkgs.nixlore.dev>
References: <396177@nixpkgs.nixlore.dev> <396177.rc2032400740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396177#discussion_r2033833926
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/selinux.nix b/nixos/modules/security/selinux.nix
> @@ -0,0 +1,119 @@
> [...]
> +      text = ''
> +        install -d -m0755 /var/lib/selinux
> +        cmd="${lib.getExe' pkgs.policycoreutils "semodule"} -s ${cfg.type} -i ${cfg.policy}/*.pp"
> +        skipSELinuxActivation=0
> +
> +        if [ -e /var/lib/selinux/activate-check ]; then
> +          if [ "$(cat /var/lib/selinux/activate-check)" == "$cmd" ]; then
> +            skipSELinuxActivation=1

Yeah, "baking" it as a derivation is the preferred way imo. However, I think the implementation I have is a decent enough to get it working. This won't be the last iteration of this module. I think we can focus on the store stuff rather than activation right now.
