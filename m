From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Replace simple activationScripts
Date: Fri, 15 Dec 2023 13:55:15 +0000
Message-ID: <263203.rc1428001509@nixpkgs.nixlore.dev>
In-Reply-To: <263203.patch.d300940637a7@nixpkgs.nixlore.dev>
References: <263203@nixpkgs.nixlore.dev> <263203.patch.d300940637a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263203#discussion_r1428001509
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -1406,18 +1406,12 @@ in
> [...]
>  
> -    # Set the host and domain names in the activation script.  Don't
> -    # clear it if it's not configured in the NixOS configuration,
> -    # since it may have been set by dhcpcd in the meantime.
> -    system.activationScripts.hostname = let
> -        effectiveHostname = config.boot.kernel.sysctl."kernel.hostname" or cfg.hostName;
> -      in optionalString (effectiveHostname != "") ''
> -        hostname "${effectiveHostname}"

This is a slight regression in behaviour.  Systemd refuses to set the transient hostname altogether if `/etc/hostname` exists. But I think that is harmless. `gethostname` will still return the  correct thing I think
