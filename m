From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/glpi-agent: init
Date: Fri, 10 Jan 2025 10:56:04 +0000
Message-ID: <361759.rc1910206970@nixpkgs.nixlore.dev>
In-Reply-To: <361759.rc1910199031@nixpkgs.nixlore.dev>
References: <361759@nixpkgs.nixlore.dev> <361759.rc1910199031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361759#discussion_r1910206970
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/glpi-agent.nix b/nixos/modules/services/monitoring/glpi-agent.nix
> @@ -0,0 +1,94 @@
> [...]
> +    else if lib.isList v then
> +      lib.concatStringsSep "," v
> +    else
> +      toString v;
> +
> +  configContent = lib.concatStringsSep "\n" (
> +    [
> +      "# Server configuration"

It's not mandatory.
But for me and my team it's more readable to see the server where it is quickly it's simpler and it's not a very big modification.
