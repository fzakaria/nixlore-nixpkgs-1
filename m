From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gdm: Fix fingerprint auth rules
Date: Wed, 03 Jul 2024 19:39:17 +0000
Message-ID: <324347.c2207061133@nixpkgs.nixlore.dev>
In-Reply-To: <324347@nixpkgs.nixlore.dev>
References: <324347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324347#issuecomment-2207061133
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, never mind – the `gdm-fingerprint.pam` does not contain `auth include login` so we still need to add `pam_gnome_keyring.so` ourselves.

I have mostly reverted https://github.com/NixOS/nixpkgs/pull/315874 since it does not do anything.

We should probably replace `gdm-autologin` with https://gitlab.gnome.org/GNOME/gdm/-/blob/81ee658c11381912131dd4a29e84190f7f9cd039/data/pam-arch/gdm-autologin.pam but I won’t do it here so that we do not block fingerprint support further.
