From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: stdenv on armv6l-linux (bootstrap tarball outdated ?)
Date: Tue, 10 Dec 2024 22:31:21 +0000
Message-ID: <364009.c2533081196@nixpkgs.nixlore.dev>
In-Reply-To: <364009@nixpkgs.nixlore.dev>
References: <364009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364009#issuecomment-2533081196
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, please test #364050 

to do so, you must download the bootstrap tools manually as follows:
```
nix-store --realize /nix/store/cwfvh58lcbyk26d34j1w26d3ladgcgn8-stdenv-bootstrap-tools-armv6l-unknown-linux-gnueabihf
nix-store --add-fixed sha256 /nix/store/cwfvh58lcbyk26d34j1w26d3ladgcgn8-stdenv-bootstrap-tools-armv6l-unknown-linux-gnueabihf/on-server/busybox --recursive
nix-store --add-fixed sha256 /nix/store/cwfvh58lcbyk26d34j1w26d3ladgcgn8-stdenv-bootstrap-tools-armv6l-unknown-linux-gnueabihf/on-server/bootstrap-tools.tar.xz
```
