From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {influxdb, influxdb2}: update to fix build on Rust 1.78
Date: Sun, 16 Jun 2024 08:52:49 +0000
Message-ID: <319969.c2171269549@nixpkgs.nixlore.dev>
In-Reply-To: <319969@nixpkgs.nixlore.dev>
References: <319969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319969#issuecomment-2171269549
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case this helps anyone else, this is how I ran `nixosTests` under binfmt emulation:
- Add `boot.binfmt.emulatedSystems = [ "aarch64-linux" ];` to my remote server
- Add `nix.settings.buildMachines.${myserver}.systems = [ "x86_64-linux" "i686-linux" "aarch64-linux" ];` to my local machine (augmenting my existing remote builder settings)
- Run `{nix,nom}-build -A pkgsCross.aarch64-multiplatform.nixosTests.influxdb2` on my local machine

éclair is right, when it has to rely on binfmt emulation it's _very_ slow (10x slower?), which hurts the most on single-threaded operations. The Rust builds saturate my server's 80 threads at first, but there's a long tail that takes a while to complete.
