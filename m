From: "TRPB" <TRPB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Option to allow containers to bind to specific interfaces
Date: Sun, 21 Jul 2024 02:58:49 +0000
Message-ID: <328812.rc1685625269@nixpkgs.nixlore.dev>
In-Reply-To: <328812.patch.71182584854e@nixpkgs.nixlore.dev>
References: <328812@nixpkgs.nixlore.dev> <328812.patch.71182584854e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328812#discussion_r1685625269
X-GitHub-Login: TRPB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -851,15 +886,37 @@ in
> [...]
>                }
>              )
> -        )) config.containers)
> +          )) config.containers)
> +        ++ (forEach portForwarding (portForward: {
> +          name = "container@${portForward.containerName}-forward-${portForward.interface}-${toString portForward.hostPort}-${portForward.protocol}";
> +          value = {
> +            bindsTo = if portForward.interface != "" && portForward.interface != "lo" then ["sys-subsystem-net-devices-${portForward.interface}.device"] else [];

I added this so that if the IP on the host changes the service will restart
