From: "clerie" <clerie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: network.target depends on netdev service directly
Date: Mon, 30 Jun 2025 14:58:39 +0000
Message-ID: <421010.rc2175288767@nixpkgs.nixlore.dev>
In-Reply-To: <421010.rc2174280124@nixpkgs.nixlore.dev>
References: <421010@nixpkgs.nixlore.dev> <421010.rc2174280124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421010#discussion_r2175288767
X-GitHub-Login: clerie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
> @@ -300,6 +300,7 @@ let
>              bindsTo = optional (!config.boot.isContainer) "dev-net-tun.device";
>              after = optional (!config.boot.isContainer) "dev-net-tun.device" ++ [ "network-pre.target" ];
>              wantedBy = [
> +              "network.target"
>                "network-setup.service"

`network-setup.service` expects interfaces to be set up because it might assign a gateway to some of them. So I would not risk something implicitly working here.
