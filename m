From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add `networking.machineId`
Date: Mon, 06 May 2024 10:33:39 +0000
Message-ID: <286140.rc1590821207@nixpkgs.nixlore.dev>
In-Reply-To: <286140.patch.be909cf5e82a@nixpkgs.nixlore.dev>
References: <286140@nixpkgs.nixlore.dev> <286140.patch.be909cf5e82a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286140#discussion_r1590821207
X-GitHub-Login: flokli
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

The same reasoning still applies as in the other PR. The machine ID shouldn't be part of your nixos configuration, if you intend to keep it stable across reboots, use the hooks provided in the impermanence setup to cause this file from being preserved across reboots.
