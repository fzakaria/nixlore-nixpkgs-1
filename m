From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-server: init module
Date: Wed, 06 Dec 2023 20:11:25 +0000
Message-ID: <272501.rc1417925133@nixpkgs.nixlore.dev>
In-Reply-To: <272501.patch.65544c693b19@nixpkgs.nixlore.dev>
References: <272501@nixpkgs.nixlore.dev> <272501.patch.65544c693b19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272501#discussion_r1417925133
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/rustdesk-server.nix b/nixos/modules/services/monitoring/rustdesk-server.nix
> @@ -0,0 +1,96 @@
> [...]
> +      description = "System user for RustDesk";
> +      isSystemUser = true;
> +      group = "rustdesk";
> +    };
> +    users.groups.rustdesk = {};
> +
> +    networking.firewall.allowedTCPPorts = [ 21115 21116 21117 21118 21119 ];
> +    networking.firewall.allowedUDPPorts = [ 21116 ];

Maybe these were meant to be guarded by `cfg.openFirewall`?

```suggestion
    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ 21115 21116 21117 21118 21119 ];
    networking.firewall.allowedUDPPorts = mkIf cfg.openFirewall [ 21116 ];
```
