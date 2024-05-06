From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add `networking.machineId`
Date: Mon, 06 May 2024 11:23:34 +0000
Message-ID: <286140.rc1590882161@nixpkgs.nixlore.dev>
In-Reply-To: <286140.rc1590821207@nixpkgs.nixlore.dev>
References: <286140@nixpkgs.nixlore.dev> <286140.rc1590821207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286140#discussion_r1590882161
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

I don't understand the reasoning. Machineid is static across reboots if you don't have a impermanence setup, and it's a world readable file anyways, so putting it in to nix store isn't a security risk. 

Instead a note could be added, that this shouldn't be used if the nix store is exposed over the network. 

Also, generally we (NixOS) try to declare our systems as much as possible in our configuration files, and machineid is not really any exception. And having hostId derived form the machineId seems like a good thing anyways according to the docs.
