From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Tue, 08 Jul 2025 11:10:37 +0000
Message-ID: <413255.c3048464380@nixpkgs.nixlore.dev>
In-Reply-To: <413255@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#issuecomment-3048464380
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently testing on non-NixOS (postmarketOS), with a flake that generates a dev shell, I want it to just use Mesa from nixpkgs:

Awesome, thanks for testing!

> So, it seems like FHS wrapping might not be necessary, if you make sure the HostThunks have matching host libraries in RPATH (e.g. libvulkan-host.so → /nix/store/<the aarch64 one here>-vulkan-loader-1.4.…/lib) these host libraries do get loaded! But also ThunksDB.json must point to full x86 paths in the nix store, or the @PREFIX_LIB@ runtime expansion must be changed to accept nix paths.

Yeah we're basically stumbling upon all the same reasons out of which nixGL was developed. Sadly we can't use the store paths without adding false dependencies in FEX to each library that it supports forwarding for. I like andre4ik3's idea of using a module on NixOS to transparently add an FHS env, but non-NixOS users will probably be stuck with nixGL and manually juggling `LD_LIBRARY_PATH`s :(
