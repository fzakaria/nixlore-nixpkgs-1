From: "Bert-Proesmans" <Bert-Proesmans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make-initrd-ng: Undefined dependencies libc.6.so
Date: Tue, 11 Mar 2025 21:38:42 +0000
Message-ID: <282145.c2715764625@nixpkgs.nixlore.dev>
In-Reply-To: <282145@nixpkgs.nixlore.dev>
References: <282145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282145#issuecomment-2715764625
X-GitHub-Login: Bert-Proesmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is your /nix/store mounted on ZFS? Then it could be likely your pool got synced and unloaded before make-initrd-ng completed activation?
Systemd is not yet ZFS dataset aware, but zfs-generators landed in 256(?) so support into nixpkgs/nixos is maybe coming soon, I saw issues about it at least.
