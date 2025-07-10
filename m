From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: network.target depends on netdev service directly
Date: Thu, 10 Jul 2025 20:57:20 +0000
Message-ID: <421010.rc2198729201@nixpkgs.nixlore.dev>
In-Reply-To: <421010.rc2174280124@nixpkgs.nixlore.dev>
References: <421010@nixpkgs.nixlore.dev> <421010.rc2174280124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421010#discussion_r2198729201
X-GitHub-Login: rnhmjoj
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

> Is network-setup not part of network.target? If it is: would it be risky to replace it?

It's not: it `wants` network.target, but is `wantedBy` multi-user.target.
