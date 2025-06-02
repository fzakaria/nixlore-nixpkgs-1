From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Mon, 02 Jun 2025 22:30:35 +0000
Message-ID: <413255.c2932735875@nixpkgs.nixlore.dev>
In-Reply-To: <413255@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#issuecomment-2932735875
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also I noticed that the `HostThunks` are located at `/nix/store/...-fex-.../nix/store/...-fex.../lib/fex-emu/HostThunks`, somehow the `$out` path is getting appended to itself.

FEX's CMake files use `${CMAKE_INSTALL_PREFIX}/${CMAKE_INSTALL_LIBDIR}/fex-emu` to determine the installation path for the `-host.so` libraries. Apparently `CMAKE_INSTALL_LIBDIR` is an absolute path into the nix store, whereas CMake documentation says it's either `lib` or `lib64`. This is easy to solve with another substituteAll line, but I'm surprised you're not hitting this in other packages.

EDIT: Using `CMAKE_INSTALL_FULL_LIBDIR` works and is actually shorter anyway. Added this as a commit in my fork, hopefully will be included in the upcoming release as well.
