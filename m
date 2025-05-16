From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Fri, 16 May 2025 08:08:16 +0000
Message-ID: <406725.rc2092555250@nixpkgs.nixlore.dev>
In-Reply-To: <406725.patch.f65e0d1c5f59@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev> <406725.patch.f65e0d1c5f59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2092555250
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
> @@ -0,0 +1,90 @@
> [...]
> +        NonBlocking = true;
> +        Requires = "nordvpnd.socket";
> +        Restart = "on-failure";
> +        RestartSec = 5;
> +        RuntimeDirectory = nordvpn;
> +        RuntimeDirectoryMode = "0750";
> +        StateDirectory = nordvpn;
> +        SupplementaryGroups = [ nordvpn ];

This shouldn't be required since it's already running as the nordvpn group
