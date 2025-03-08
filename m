From: "leonm1" <leonm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matter-server: fix permission denied error in 7.0.1
Date: Sat, 08 Mar 2025 14:42:16 +0000
Message-ID: <384651.rc1986094541@nixpkgs.nixlore.dev>
In-Reply-To: <384651.rc1975609178@nixpkgs.nixlore.dev>
References: <384651@nixpkgs.nixlore.dev> <384651.rc1975609178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384651#discussion_r1986094541
X-GitHub-Login: leonm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/matter-server.nix b/nixos/modules/services/home-automation/matter-server.nix
> @@ -89,7 +89,7 @@ in
>          AmbientCapabilities = "";
>          CapabilityBoundingSet = "";
>          DevicePolicy = "closed";
> -        DynamicUser = true;
> +        DynamicUser = false;

I believe this is now resolved. We're back to using DynamicUser=true, and instead of TemporaryFileSystem=/ we're using an ephemeral root in the systemd-managed runtime directory.
