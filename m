From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: add extraSetFlags to configure daemon
Date: Sun, 15 Sep 2024 19:48:43 +0000
Message-ID: <309551.rc1760308192@nixpkgs.nixlore.dev>
In-Reply-To: <309551.rc1596363998@nixpkgs.nixlore.dev>
References: <309551@nixpkgs.nixlore.dev> <309551.rc1596363998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309551#discussion_r1760308192
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -115,7 +115,9 @@ in {
>        script = ''
>          status=$(${config.systemd.package}/bin/systemctl show -P StatusText tailscaled.service)
>          if [[ $status != Connected* ]]; then

Ok, then we should definitely document that a restart of the oneshot service is required **after** running `tailscale up`.
Because currently it's not obvious when/how this option works and it's sadly also not at all declarative 😔
