From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add `networking.machineId`
Date: Wed, 27 Mar 2024 14:06:40 +0000
Message-ID: <286140.rc1541186679@nixpkgs.nixlore.dev>
In-Reply-To: <286140.patch.be909cf5e82a@nixpkgs.nixlore.dev>
References: <286140@nixpkgs.nixlore.dev> <286140.patch.be909cf5e82a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286140#discussion_r1541186679
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -541,6 +544,28 @@ in
> [...]
> +        The ID is generated randomly on boot, if it does not already exists.
> +
> +        The current machine ID can be found in `/etc/machine-id`.
> +
> +        The primary use case is to ensure a unique identifier for the computer, used
> +        by e.g. systemd journal.
> +        If `networking.machineId` is set, but `networking.hostId` is not set, the
> +        hostId will be derived from the machineId specified.

This word seems redundant to me:
```suggestion
        hostId will be derived from the machineId.
```
