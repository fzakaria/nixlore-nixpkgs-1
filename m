From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/selinux: init
Date: Tue, 08 Apr 2025 17:02:21 +0000
Message-ID: <396177.rc2033663061@nixpkgs.nixlore.dev>
In-Reply-To: <396177.rc2032400740@nixpkgs.nixlore.dev>
References: <396177@nixpkgs.nixlore.dev> <396177.rc2032400740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396177#discussion_r2033663061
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

I don't think we need a line separated list since if the policy itself changes then it'll rebuild anyway. I don't see why adding additional complexity is necessary.
