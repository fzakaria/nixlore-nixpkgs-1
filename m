From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireplumber: add `enableSystemd` option
Date: Thu, 30 May 2024 13:09:19 +0000
Message-ID: <315847.c2139522484@nixpkgs.nixlore.dev>
In-Reply-To: <315847@nixpkgs.nixlore.dev>
References: <315847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315847#issuecomment-2139522484
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When is this useful?

presumably it's useful in the same types of places where [`pipewire`'s `enableSystemd` option](https://github.com/NixOS/nixpkgs/pull/174774) is useful, but the author of that PR never explained their intent.

for my specific case, i run `seatd` and `s6` for managing user sessions/services -- no logind/pam-system/`systemd --user`/etc. pipewire and wireplumber both work with that setup if you poke them right -- with or without `enableSystemd` -- but i saw that flag existed for pipewire and thought it would be nice to have for wireplumber too so that it doesn't even try the systemd-specific codepaths.
