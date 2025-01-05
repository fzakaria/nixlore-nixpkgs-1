From: "tjkeller-xyz" <tjkeller-xyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wpa_supplicant: cannot use secret SSIDs
Date: Sun, 05 Jan 2025 17:18:43 +0000
Message-ID: <370938.c2571694227@nixpkgs.nixlore.dev>
In-Reply-To: <370938@nixpkgs.nixlore.dev>
References: <370938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370938#issuecomment-2571694227
X-GitHub-Login: tjkeller-xyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also see this: https://discourse.nixos.org/t/wifi-hide-email-identitiy-in-eduroam-config/52548?u=rnhmjoj

Thanks!! Didn't know about `allowAuxiliaryImperativeNetworks`, this works perfect for me:
```nix
networking.wireless = {
  enable = true;  # Enables wireless support via wpa_supplicant.
  userControlled.enable = true;
  allowAuxiliaryImperativeNetworks = true;  # Networks defined in aux imperitive networks (/etc/wpa_supplicant.conf)
};

# Link /etc/wpa_supplicant.conf -> secret config
environment.etc."wpa_supplicant.conf" = {
  source = config.sops.secrets.wpa_supplicant-conf.path;
};
```
Networks are then stored in my secret in the wpa_supplicant.conf fmt
