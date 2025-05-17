From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-user-share: build in release mode
Date: Sat, 17 May 2025 23:01:22 +0000
Message-ID: <407667.c2888626711@nixpkgs.nixlore.dev>
In-Reply-To: <407667@nixpkgs.nixlore.dev>
References: <407667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407667#issuecomment-2888626711
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

meson's `buildtype = plain` seems to exist specifically to say "_don't_ insert and debug/optimization flags; just invoke the compiler(s) and let them decide the defaults". from that perspective, `gnome-user-share` is doing exactly what we asked it to do.

when it comes to C, the nix cc-wrapper injects `-O2` by default but configurable by stdenv. gnome-user-share _does_ still go through our rust wrapper, but our rust wrapper doesn't inject optimizations in the default stdenv; if we wanted to be consistent here, we should have that rust wrapper inject consistent flags. instead it's `cargoBuildHook` (for cargo-native projects) which injects `--profile release` today, and then packages which use cargo from within a different build system (like here) are just left on their own.

anyway, we probably just want to push some of the logic that lives in `cargoBuildHook` today down a layer instead of messing with the build flags way up here.
