From: "physics-enthusiast" <physics-enthusiast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emulated cross-architecture build leaves a broken rust-std derivation on NixOS
Date: Mon, 08 Apr 2024 05:14:40 +0000
Message-ID: <297340.c2041878970@nixpkgs.nixlore.dev>
In-Reply-To: <297340@nixpkgs.nixlore.dev>
References: <297340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297340#issuecomment-2041878970
X-GitHub-Login: physics-enthusiast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bltavares Seems to be a regression introduced by QEMU 8.2. Most distros (and the `setup-qemu-action` for Github Actions) are on 8.1, while `nixos-unstable` updated to the 8.2 branch around 4 months ago (commit fc38d28b26904c294b33b64cdce0866e778b6bc8). If you pin nixpkgs to [this branch](https://github.com/physics-enthusiast/nixpkgs/tree/test) of my fork (which partially reverts QEMU to 8.1.3) the build should succeed. I based that branch on your perl and qemu-user-static branches when I was trying to troubleshoot, but in theory this should work for dynamically linked QEMU as well. You can test this by pinning mainline nixpkgs to commit a45f095fced4dbafce7cc65c800b7c70302025ab (which should be the commit immediately preceding the update to 8.2), although I haven't tried that yet. Still unsure of the root cause, but based on the [changelogs](https://wiki.qemu.org/ChangeLog/8.2) it appears to be either a `/proc/cpuinfo` issue or a vDSO issue.
