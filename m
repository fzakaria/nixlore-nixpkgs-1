From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powerstation: init at 0.4.2
Date: Tue, 24 Dec 2024 05:57:12 +0000
Message-ID: <367781.rc1896426497@nixpkgs.nixlore.dev>
In-Reply-To: <367781.patch.daaab4b15344@nixpkgs.nixlore.dev>
References: <367781@nixpkgs.nixlore.dev> <367781.patch.daaab4b15344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367781#discussion_r1896426497
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/powerstation.nix b/nixos/modules/services/hardware/powerstation.nix
> @@ -0,0 +1,35 @@
> [...]
> +    enable = lib.mkEnableOption "PowerStation";
> +    package = lib.mkPackageOption pkgs "powerstation" { };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +
> +    systemd.services.powerstation = {

Please set user and group (to root, I guess?).
