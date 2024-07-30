From: "jonathan-conder" <jonathan-conder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: enable pam_systemd_loadkey if available
Date: Tue, 30 Jul 2024 10:34:46 +0000
Message-ID: <286587.c2258029717@nixpkgs.nixlore.dev>
In-Reply-To: <286587@nixpkgs.nixlore.dev>
References: <286587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286587#issuecomment-2258029717
X-GitHub-Login: jonathan-conder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed some proposed changes (but feel free to edit, e.g. go back to https://github.com/NixOS/nixpkgs/commit/2ff30bbb8e75632dc776b653e69c9ab067f4251a).

The only reason to prefer `pam_systemd_loadkey` over `pam_gdm` is that it's more configurable. So I've added a config option here. This isn't ideal, e.g. I copy/pasted a utility function from `nixos/modules/security/pam.nix`. But I don't have time at the moment to make a better version.

Not sure if `autoLogin` should be made into a `submodule`.

I've tested with my `keyname=luks2-pin` setup (from [this commit](https://github.com/jonathan-conder/nixpkgs/commits/pam_systemd_loadkey_test2/) based on nixos-unstable from a few days ago) and it does unlock `gnome-keyring`.
