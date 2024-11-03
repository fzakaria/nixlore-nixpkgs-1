From: "claha" <claha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/glances: init
Date: Sun, 03 Nov 2024 10:27:52 +0000
Message-ID: <303320.rc1826949511@nixpkgs.nixlore.dev>
In-Reply-To: <303320.rc1825342637@nixpkgs.nixlore.dev>
References: <303320@nixpkgs.nixlore.dev> <303320.rc1825342637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303320#discussion_r1826949511
X-GitHub-Login: claha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/glances.nix b/nixos/modules/services/monitoring/glances.nix
> @@ -0,0 +1,79 @@
> [...]
> +    systemd.services."glances" = {
> +      description = "Glances";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        User = "root";

User and group added, been running it since yesterday and seems to work fine together with the hardening as well
