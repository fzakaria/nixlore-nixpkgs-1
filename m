From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idris2Pkgs.idris2-rational: init at 2024-06-29
Date: Sat, 29 Jun 2024 21:12:54 +0000
Message-ID: <323443.c2198337375@nixpkgs.nixlore.dev>
In-Reply-To: <323443@nixpkgs.nixlore.dev>
References: <323443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323443#issuecomment-2198337375
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All of that said, I'm not sure we want to start adding more packages to the nixpkgs `idris2Packages` namespace. The current packages in the namespace are all directly related to the compiler itself and so they are foundational in getting a development environment up and running or building other projects. I've found it quite approachable so far to build dependencies in my own projects instead of relying on whatever version happens to be packaged with nixpkgs. For example, here's a project that uses `node2nix` and also builds numerous Idris dependencies before using `buildIdris` to build the final result: https://github.com/mattpolzin/harmony/blob/main/default.nix

This was partly the thinking with making `idris2Packages` just point to the default derivation in the `compiler/idris2` directory: Package things essential to building projects with the compiler as opposed to indexing a larger set of projects. I also think that the amount of energy the Idris community can put towards maintaining nixpkgs is a factor. Without an update script and possibly a few active maintainers, I worry that packages added here will be very likely to stop building sooner than later which sounds pretty inconvenient to me.

I'm not trying to be authoritative about this, though. I am the only person actively maintaining the nixpkgs Idris2 stuff right now, but maybe everything I said above is too counter to the philosophy of nixpkgs for me to rightly claim it.
