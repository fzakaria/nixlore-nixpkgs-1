From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mycelium: init
Date: Mon, 18 Mar 2024 22:03:14 +0000
Message-ID: <296949.rc1529343867@nixpkgs.nixlore.dev>
In-Reply-To: <296949.patch.b82a5ef76415@nixpkgs.nixlore.dev>
References: <296949@nixpkgs.nixlore.dev> <296949.patch.b82a5ef76415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296949#discussion_r1529343867
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mycelium.nix b/nixos/modules/services/networking/mycelium.nix
> @@ -0,0 +1,123 @@
> [...]
> +  };
> +  config = lib.mkIf cfg.enable {
> +    networking.firewall.allowedTCPPorts = lib.optionals cfg.openFirewall [ 9651 ];
> +    networking.firewall.allowedUDPPorts = lib.optionals cfg.openFirewall [ 9650 9651 ];
> +
> +    systemd.services.mycelium = {
> +      description = "Mycelium network";
> +      wantedBy = [ "multi-user.target" ];

Please add a `After=network.target`, as per https://systemd.io/NETWORK_ONLINE/.
