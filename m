From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add `networking.machineId`
Date: Mon, 06 May 2024 11:26:59 +0000
Message-ID: <286140.rc1590886712@nixpkgs.nixlore.dev>
In-Reply-To: <286140.rc1590821207@nixpkgs.nixlore.dev>
References: <286140@nixpkgs.nixlore.dev> <286140.rc1590821207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286140#discussion_r1590886712
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -54,6 +54,25 @@ let
>    subsystemDevice = interface:
>      "sys-subsystem-net-devices-${escapeSystemdPath interface}.device";
>  
> +  # From https://www.freedesktop.org/software/systemd/man/machine-id.html:
> +  # "[The machine] ID uniquely identifies the host.
> +  # It should be considered "confidential", and must not be exposed
> +  # in untrusted environments, in particular on the network.

(I guess what I'm saying is, it's confidential to the network, not to the host itself, given the uog=r permissions)
