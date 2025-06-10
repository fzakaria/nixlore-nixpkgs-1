From: "ruffsl" <ruffsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Tue, 10 Jun 2025 04:45:25 +0000
Message-ID: <406725.rc2136898517@nixpkgs.nixlore.dev>
In-Reply-To: <406725.patch.f65e0d1c5f59@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev> <406725.patch.f65e0d1c5f59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2136898517
X-GitHub-Login: ruffsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
> @@ -0,0 +1,142 @@
> [...]
> +          # nordvpnd needs CAP_NET_ADMIN to configure network interfaces
> +          AmbientCapabilities = "CAP_NET_ADMIN";
> +          CapabilityBoundingSet = "CAP_NET_ADMIN";
> +          ExecStart = lib.getExe' nordvpnPkg "nordvpnd";
> +          Group = cfg.group;
> +          KillMode = "process";
> +          NonBlocking = true;
> +          Requires = "nordvpnd.socket";

Where is the definition for this `nordvpnd.socket`? Must that systemd unit also be declared here in this same service module file? I.e. is there TCP port or unit socket path is this .socket mapped to?
