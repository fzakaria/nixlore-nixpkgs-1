From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libarchive
Date: Sat, 06 Jul 2024 12:37:14 +0000
Message-ID: <300512.c2211758173@nixpkgs.nixlore.dev>
In-Reply-To: <300512@nixpkgs.nixlore.dev>
References: <300512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300512#issuecomment-2211758173
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried building libarchive again in a fresh nixos/nix container as I wrote above (nixpkgs flake input at 9f4128e00b0ae8ec65918efeba59db998750ead6), but interestingly the first run failed `bsdtar_test`, a second and all following runs (even in fresh containers) however somehow did not? Build directory is still `/tmp` and that is still not a tmpfs mount for me (inside the container). Because the first build failed I tried a rerun with `--keep-failed` and it just worked that time and more attempts after that in the same container, but also fresh containers with and without `--keep-failed` succeeded. Maybe the test is flaky now? This time my setup was in a rootless podman container on a recent Arch Linux though, not like last time in a rootless podman container on a recent NixOS (both have BTRFS as a root fs on the host though and are probably using overlayfs for the container stuff). I'll try again on the machine with NixOS as well later
