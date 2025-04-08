From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/selinux: init
Date: Tue, 08 Apr 2025 17:30:31 +0000
Message-ID: <396177.rc2033713391@nixpkgs.nixlore.dev>
In-Reply-To: <396177.rc2032400740@nixpkgs.nixlore.dev>
References: <396177@nixpkgs.nixlore.dev> <396177.rc2032400740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396177#discussion_r2033713391
X-GitHub-Login: numinit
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

Is there a way to completely clear out the old policy, then? My point is that if there's a SELinux policy module loaded in the old policy but not in the new one, it will still be loaded after reactivation. I believe this is a valid concern and not a hypothetical, so was offering some ways around it. We should also make sure that the same policy modules are replaced after reactivation and not duplicated with the old ones.
