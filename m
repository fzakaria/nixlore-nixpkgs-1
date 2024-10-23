From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/victoriametrics: add storageLocation setting
Date: Wed, 23 Oct 2024 12:55:48 +0000
Message-ID: <347597.c2432064366@nixpkgs.nixlore.dev>
In-Reply-To: <347597@nixpkgs.nixlore.dev>
References: <347597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347597#issuecomment-2432064366
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think [prometheus's module](https://github.com/NixOS/nixpkgs/blob/nixos-24.05/nixos/modules/services/monitoring/prometheus/default.nix) is a good reference, it seems a good idea to to align victoriametrics' implementation with it.

---

I made another PR for this #350737.

As for DynamicUser & tmpfs as root, according to https://github.com/systemd/systemd/issues/25097#issuecomment-1929074961, symlink will not work, bind mounts is a solution.
