From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grafana-alloy: add NixOS module
Date: Mon, 10 Jun 2024 11:55:59 +0000
Message-ID: <318306.rc1633125579@nixpkgs.nixlore.dev>
In-Reply-To: <318306.rc1632923436@nixpkgs.nixlore.dev>
References: <318306@nixpkgs.nixlore.dev> <318306.rc1632923436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318306#discussion_r1633125579
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana-alloy.nix b/nixos/modules/services/monitoring/grafana-alloy.nix
> @@ -0,0 +1,80 @@
> [...]
> +      serviceConfig = {
> +        Restart = "always";
> +        DynamicUser = true;
> +        RestartSec = 2;
> +        SupplementaryGroups = [
> +          # allow to read the systemd journal for loki log forwarding
> +          "systemd-journal"
> +        ];

Okay, so let's keep it like this. I'll open an upstream issue and link to this. Thanks!
