From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gnome-keyring: rewrite module and fix unlocking on GDM session login
Date: Thu, 30 May 2024 15:26:26 +0000
Message-ID: <315874.c2139938306@nixpkgs.nixlore.dev>
In-Reply-To: <315874@nixpkgs.nixlore.dev>
References: <315874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315874#issuecomment-2139938306
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> GDM uses gdm-password as the PAM service name for both logins and unlocks.
> So unlock gnome-keyring as part of `gdm-password`.
> Without this, keyrings may not be unlocked properly for GDM 45+.

Do you have some tips for reproducing this? Keyring unlocks fine for me on 46.

---

The whole GDM PAM setup would deserve a re-do but PAM feels like black magic, and the man page probably contains a curse that erases my memory every time I look at it.
