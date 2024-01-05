From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-server: init module
Date: Fri, 05 Jan 2024 14:38:31 +0000
Message-ID: <272501.rc1442959397@nixpkgs.nixlore.dev>
In-Reply-To: <272501.rc1417926363@nixpkgs.nixlore.dev>
References: <272501@nixpkgs.nixlore.dev> <272501.rc1417926363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272501#discussion_r1442959397
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/rustdesk-server.nix b/nixos/modules/services/monitoring/rustdesk-server.nix
> @@ -0,0 +1,96 @@
> [...]
> +    };
> +  in lib.mkIf cfg.enable {
> +    users.users.rustdesk = {
> +      description = "System user for RustDesk";
> +      isSystemUser = true;
> +      group = "rustdesk";
> +    };
> +    users.groups.rustdesk = {};

DynamicUser and system user creation can be combined - in that case only the extra isolation of DynamicUser is applied (and if database socket authentication is used then it's usually required aswell to have a fixed system user instead of just DynamicUser)

also you don't really need to get rid of the security flags you already set
