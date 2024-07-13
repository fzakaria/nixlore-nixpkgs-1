From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: use dwarfdump from cctools-llvm
Date: Sat, 13 Jul 2024 03:51:34 +0000
Message-ID: <326703.c2226754388@nixpkgs.nixlore.dev>
In-Reply-To: <326703@nixpkgs.nixlore.dev>
References: <326703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326703#issuecomment-2226754388
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about that. cctools was reverted back to cctools-port as part of https://github.com/NixOS/nixpkgs/pull/322388, darwin.binutils(.bintools) being the effective replacement for cctools-llvm in most cases.

~~When https://github.com/NixOS/nixpkgs/pull/307880 is merged, `dwarfdump` will be found in ld64 since it comes from that upstream.~~ cctools-apple and cctools-llvm will be added to `darwin-aliases.nix`, preventing their use in nixpkgs. There will be a follow-up treewide PR adding an alias for cctools-port.

Update: This was a good PR because it found a mistake in my ld64 derivation. `dwarfdump` comes from LLVM. I don’t know why I thought it was an alias for `unwinddump`. I’ll also fix https://github.com/NixOS/nixpkgs/pull/307880.

The change LGTM for master. I’m going to go ahead and merge it, so I can pull it into my ld64 PR with the change to use the ld64 package from cctools-llvm.
