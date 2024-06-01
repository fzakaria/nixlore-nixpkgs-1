From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: make packages configurable
Date: Sat, 01 Jun 2024 19:36:59 +0000
Message-ID: <300751.rc1623272024@nixpkgs.nixlore.dev>
In-Reply-To: <300751.patch.b0a25560e7fc@nixpkgs.nixlore.dev>
References: <300751@nixpkgs.nixlore.dev> <300751.patch.b0a25560e7fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300751#discussion_r1623272024
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -603,61 +697,68 @@ in
> [...]
> -        path = id: "/run/NetworkManager/system-connections/${id}.nmconnection";
> +        substProfile = profile: let
> +          ini = pkgs.formats.ini { };
> +
> +          connectionPath = id:
> +            "/run/NetworkManager/system-connections/${id}.nmconnection";
> +
> +          inputPath = ini.generate (escapeShellArg profile.n) profile.v;

Error here, should be `lib.ini`.
