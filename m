From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] wazuh-agent: init at 4.7.3
Date: Mon, 13 May 2024 02:07:29 +0000
Message-ID: <309573.rc1597794037@nixpkgs.nixlore.dev>
In-Reply-To: <309573.patch.cc90d5e2ef03@nixpkgs.nixlore.dev>
References: <309573@nixpkgs.nixlore.dev> <309573.patch.cc90d5e2ef03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309573#discussion_r1597794037
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/wazuh/wazuh.nix b/nixos/modules/services/security/wazuh/wazuh.nix
> @@ -0,0 +1,121 @@
> [...]
> +      {
> +        assertion = !( cfg.agent.managerIP == "" );
> +        message = "services.wazuh.agent.managerIP must be set";
> +      }
> +      {
> +        assertion = cfg.agent.managerPort > 0 && cfg.agent.managerPort <= 65535;
> +        message = "services.wazuh.agent.managerPort is set to a port out of range";
> +      }

Use `types.port` instead.
