From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Tue, 10 Jun 2025 22:27:57 +0000
Message-ID: <406725.rc2138864723@nixpkgs.nixlore.dev>
In-Reply-To: <406725.rc2136898517@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev> <406725.rc2136898517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2138864723
X-GitHub-Login: different-error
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

ahh I forget there was the `.socket` definition, thanks for pointing it out, will add soon

```
[Unit]
Description=NordVPN Daemon Socket
PartOf=nordvpnd.service

[Socket]
ListenStream=/run/nordvpn/nordvpnd.sock
NoDelay=true
# SocketUser=root
SocketGroup=nordvpn
SocketMode=0770
DirectoryMode=0750
NoDelay=true

[Install]
WantedBy=sockets.target
```
