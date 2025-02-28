From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matter-server: fix permission denied error in 7.0.1
Date: Fri, 28 Feb 2025 16:07:59 +0000
Message-ID: <384651.rc1975662711@nixpkgs.nixlore.dev>
In-Reply-To: <384651.rc1975609178@nixpkgs.nixlore.dev>
References: <384651@nixpkgs.nixlore.dev> <384651.rc1975609178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384651#discussion_r1975662711
X-GitHub-Login: mweinelt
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

Indeed, no user means it runs as root.
