From: "tjkeller-xyz" <tjkeller-xyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wpa_supplicant: cannot use secret SSIDs
Date: Sat, 04 Jan 2025 20:42:27 +0000
Message-ID: <370938.c2571406776@nixpkgs.nixlore.dev>
In-Reply-To: <370938@nixpkgs.nixlore.dev>
References: <370938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370938#issuecomment-2571406776
X-GitHub-Login: tjkeller-xyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed, I think this is a serious oversight.

I think it would be even more ideal to have a method that would allow for loading an arbitrary number of networks from a config: e.g. 		
```
networking.wireless = {
  enable = true;  
  extraConfigFile = config.sops.secrets.networksExtraConfigFile.path;  # Using sops-nix
};
```
This way, networks could be defined through a secret config using the wpa_supplicant.conf config format. The only downside I see to this is having to append this config to wpa_supplicant.conf whenever the service is started, but it is still much simpler than the previous method which also generated the config on the fly.
