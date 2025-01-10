From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/glpi-agent: init
Date: Fri, 10 Jan 2025 12:45:48 +0000
Message-ID: <361759.rc1910330866@nixpkgs.nixlore.dev>
In-Reply-To: <361759.rc1910199031@nixpkgs.nixlore.dev>
References: <361759@nixpkgs.nixlore.dev> <361759.rc1910199031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361759#discussion_r1910330866
X-GitHub-Login: GaetanLepage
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

> I think the readability of the NixOS module is more important than the readability of the generated file, and when I see this kind of construct, it makes me question things like "does the order of entries actually matter".

I agree with this and would advise for going with the straightforward generic implem.
