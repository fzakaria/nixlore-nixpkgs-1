From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] sysbox: init at 0.6.2
Date: Wed, 07 Feb 2024 07:52:38 +0000
Message-ID: <273241.rc1481023766@nixpkgs.nixlore.dev>
In-Reply-To: <273241.patch.8239b414cffc@nixpkgs.nixlore.dev>
References: <273241@nixpkgs.nixlore.dev> <273241.patch.8239b414cffc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273241#discussion_r1481023766
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/sysbox.nix b/nixos/modules/virtualisation/sysbox.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.sysbox-mgr = {
> +      description = "Sysbox Manager Service";
> +      wantedBy = [ "multi-user.target" ];
> +
> +      path = [ pkgs.rsync pkgs.kmod pkgs.iptables ];
> +      script = "${cfg.package}/bin/sysbox-mgr";

would `lib.getExe` not be more appropriate here? ( and all following uses like this )
