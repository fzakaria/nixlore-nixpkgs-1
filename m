From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Fri, 10 Jan 2025 14:04:16 +0000
Message-ID: <368739.c2582782558@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2582782558
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, first of all, it's not as much of a `/` vs `/nix` separation as just Nix preferring to waste space instead of risking some other issues. I use separate `/nix` mostly so that I can use BtrFS there and Ext4 for the rest (and I have separate `/var/` and `/tmp` too, and I re-mkfs `/tmp` on boot, etc.) And by now I have given up and embraced LVM2.

If you can afford adding a new large allocation for `/nix`, copying stuff from the current store then mounting over `/nix` then updating the configuration then rebuilding (then at some point non-recursively-bind-mounting `/` elsewhere to cleanup the old `/nix`) should work. There is a bit of «if you can plan your own version based on a badly written terse explanation, you will be able to make it work, if you need a good explanation, it might be hard to implement for you» though.

Note also that reinstalling, when you have separate `/home` and you can copy over most of the things from the current `configuration.nix`, will give you a system closer to the current choices than what is typically implied by  «reinstalling from scratch». You probably lose your pinned state of local development shells, but this can also be rebuilt with just a bit of automated downloading, not manual system reconfiguration.
