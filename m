From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] broadcast-box: init at 0-unstable-2025-06-04
Date: Mon, 25 Nov 2024 10:09:28 +0000
Message-ID: <288443.rc1856296264@nixpkgs.nixlore.dev>
In-Reply-To: <288443.patch.4dbade0a185d@nixpkgs.nixlore.dev>
References: <288443@nixpkgs.nixlore.dev> <288443.patch.4dbade0a185d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288443#discussion_r1856296264
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/broadcast-box.nix b/nixos/modules/services/video/broadcast-box.nix
> @@ -0,0 +1,271 @@
> [...]
> +
> +    networking.firewall = {
> +      allowedTCPPorts = optionals cfg.openFirewall tcpPorts ++ optionals cfg.web.openFirewall webPorts;
> +      allowedUDPPorts = optionals cfg.openFirewall udpPorts;
> +    };
> +  };
> +
> +  options.services.broadcast-box = {

nit:

`options` usually come first in a module file.
