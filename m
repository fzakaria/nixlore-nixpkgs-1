From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gdm: Fix fingerprint auth rules
Date: Wed, 03 Jul 2024 19:07:56 +0000
Message-ID: <324347.c2207006932@nixpkgs.nixlore.dev>
In-Reply-To: <324347@nixpkgs.nixlore.dev>
References: <324347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324347#issuecomment-2207006932
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point, `gdm-password.enableGnomeKeyring = true;` and `gdm-autologin.enableGnomeKeyring = true;` won’t do anything either.

Though, I do not think it makes sense to copy the Arch PAM config as-is everywhere – we already have `pam_gnome_keyring.so` in `login` PAM module.

Actually, maybe, thanks to that, we might not need `pam_gnome_keyring.so` here at all.

I believe Arch skips the `pam_gnome_keyring.so` rule when `pam_gdm.so` fails. But since we were already calling `pam_gnome_keyring.so` in `pam.d/login` without issue even without running `pam_gdm.so`, it is probably fine to get rid of the conditional. After all, the only thing `pam_gdm.so` does is make sure passwords from early boot are available to later rules (same as `pam_systemd_loadkeys.so`, which should replace it). And I would expect the `optional pam_gnome_keyring.so` rule to just fail (which would be ignored) when a password is not available.
