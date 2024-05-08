From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add support for soft-reboot
Date: Wed, 08 May 2024 03:36:43 +0000
Message-ID: <309911.c2099677234@nixpkgs.nixlore.dev>
In-Reply-To: <309911@nixpkgs.nixlore.dev>
References: <309911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309911#issuecomment-2099677234
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the minimal required part of this PR is the two additional upstream units and the wrapper mount point. It's enough for the `nixos-rebuild boot` then `systemctl soft-reboot` workflow to work as `nixos-rebuild boot` already links the system profile to `/nix/var/nix/profiles/system`. There are no need for the `/run/next-system` shenanigans.
