From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/loki: Start Loki after the network comes online
Date: Wed, 10 Jul 2024 11:44:53 +0000
Message-ID: <311991.rc1672122240@nixpkgs.nixlore.dev>
In-Reply-To: <311991.patch.8e02b5f478f6@nixpkgs.nixlore.dev>
References: <311991@nixpkgs.nixlore.dev> <311991.patch.8e02b5f478f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311991#discussion_r1672122240
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/loki.nix b/nixos/modules/services/monitoring/loki.nix
> @@ -93,6 +93,8 @@ in {
>  
>      systemd.services.loki = {
>        description = "Loki Service Daemon";
> +      wants = [ "network-online.target" ];
> +      after = [ "network-online.target" ];

LGTM.
Same with https://github.com/grafana/loki/blob/v3.1.0/tools/packaging/loki.service#L3-L4.
