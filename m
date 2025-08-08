From: "i-love-lean" <i-love-lean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pam: Ability to enable systemd_loadkey
Date: Fri, 08 Aug 2025 18:47:48 +0000
Message-ID: <417965.c3168995157@nixpkgs.nixlore.dev>
In-Reply-To: <417965@nixpkgs.nixlore.dev>
References: <417965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417965#issuecomment-3168995157
X-GitHub-Login: i-love-lean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had actually already had `systemd.services.sddm.serviceConfig.KeyringMode = "inherit";` instead, because [arch wiki says to edit sddm.service](https://wiki.archlinux.org/title/KDE_Wallet#Using_SDDM_autologin_and_LUKS_encryption). Kinda weird that you need to change the keyring mode on a different service in NixOS than you do in Arch.

On NixOS, only one display manager can be enabled so its systemd unit file is called `display-manager.service` instead of the name of the display manager. (Interestingly in Arch, `sddm.service` is aliased to `display-manager.service` so editing `display-manager.service` instead of `sddm.service` might work but I haven't tried it)
