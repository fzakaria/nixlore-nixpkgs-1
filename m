From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: use Path.resolve() instead of readlink()
Date: Fri, 21 Feb 2025 22:56:35 +0000
Message-ID: <384060.c2675782127@nixpkgs.nixlore.dev>
In-Reply-To: <384060@nixpkgs.nixlore.dev>
References: <384060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384060#issuecomment-2675782127
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is the proper way to test this, but

`nix build nixpkgs/8912150388383fd562b317c2ce9e7184d6fb05f4#nixos-rebuild-ng ; sudo ./result/bin/nixos-rebuild-ng test` did work for me. (I was going to try switching my whole system to that commit, but it fails with something unrelated)

(doing `cd result/bin ; sudo ./nixos-rebuild-ng` failed, but I see that `nixos-rebuild-ng test` makes a `result` symlink so that makes sense, that's inside the store)
