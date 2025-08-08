From: "i-love-lean" <i-love-lean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pam: Ability to enable systemd_loadkey
Date: Fri, 08 Aug 2025 18:22:41 +0000
Message-ID: <417965.c3168942055@nixpkgs.nixlore.dev>
In-Reply-To: <417965@nixpkgs.nixlore.dev>
References: <417965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417965#issuecomment-3168942055
X-GitHub-Login: i-love-lean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition to the PAM edit, you also need these lines:
```nix
boot.initrd.systemd.enable = true;
services.displayManager.autoLogin.user = "your username";
# Give SDDM permission to read LUKS password for autologin
systemd.services.display-manager.serviceConfig.KeyringMode = "inherit";
```
