From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-server: init module
Date: Mon, 18 Dec 2023 09:41:11 +0000
Message-ID: <272501.rc1429798208@nixpkgs.nixlore.dev>
In-Reply-To: <272501.patch.65544c693b19@nixpkgs.nixlore.dev>
References: <272501@nixpkgs.nixlore.dev> <272501.patch.65544c693b19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272501#discussion_r1429798208
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/rustdesk-server.nix b/nixos/modules/services/monitoring/rustdesk-server.nix
> @@ -0,0 +1,92 @@
> [...]
> +    users.users.rustdesk = {
> +      description = "System user for RustDesk";
> +      isSystemUser = true;
> +      group = "rustdesk";
> +    };
> +    users.groups.rustdesk = {};
> +
> +    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ 21115 21116 21117 21118 21119 ];

To prevent the documentation from diverging from the implementation, maybe add an attribute for the TCP and UDP ports in "let ... in" and reference that both here and in the option description for openFirewall?
