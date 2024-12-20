From: "Kidplayer666" <Kidplayer666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Immich not able to be acessed outside the localhost
Date: Fri, 20 Dec 2024 21:19:12 +0000
Message-ID: <366934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366934
X-GitHub-Login: Kidplayer666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Despite setting the services.immich.openFirewall option to true, the port to 2283 to true, I am unable to access immich anywhere outside the host itself. Other services like jellyfin do work correctly, and I am able to use it on my laptop for example.

## Steps To Reproduce

Steps to reproduce the behavior:
this is the config i am using. Jellyfin does correctly show up on other machines, it is just immich that is failing
```
  services={
	immich={
	    enable=true;
	    mediaLocation="/mnt/discobackup/Immich/Library/";
	    openFirewall=true;
	    port=2283;
            host="localhost";
	};
	jellyfin={
		enable=true;
		openFirewall=true;
		user="someuser";
		dataDir="somewhere";
		configDir="somewhere/config";
		cacheDir="somewhere/cache";
	};
  };
  networking.firewall = {
	enable = true;
	allowedTCPPorts = [ 8096 2283 ];
	allowedUDPPortRanges = [
		{ from = 2000; to = 3000; }
		{ from = 8000; to = 8200; }
	];
  };
```
## Expected behavior
I was supposed to easily be able to access my Immich server on my local network but i do not seem to be able to do so
I also attempted to set the firewall manually but to no avail.

## Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.66, NixOS, 25.05 (Warbler), 25.05beta723344.d3c42f187194`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/home/someuser/.nix-defexpr/channels/nixpkgs`

## Notify maintainers
@jvanbruegge

---
GitHub: https://github.com/NixOS/nixpkgs/issues/366934
