From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] adguard-exporter: init at 0-unstable-2020-11-07, add service
Date: Sat, 25 May 2024 14:06:20 +0000
Message-ID: <314291.rc1614691289@nixpkgs.nixlore.dev>
In-Reply-To: <314291.patch.6d91642a9cdf@nixpkgs.nixlore.dev>
References: <314291@nixpkgs.nixlore.dev> <314291.patch.6d91642a9cdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314291#discussion_r1614691289
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/adguard-exporter.nix b/nixos/modules/services/monitoring/adguard-exporter.nix
> @@ -0,0 +1,117 @@
> [...]
> +  config = mkIf cfg.enable {
> +    users.groups.adguard-exporter = { };
> +    users.users.adguard-exporter = {
> +      description = "adguard-exporter Service User";
> +      group = "adguard-exporter";
> +      isSystemUser = true;
> +    };
> +

with `DynamicUser = true` this shouldn't be required
