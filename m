From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hare: embed paths for cross-compilation toolchains
Date: Mon, 18 Dec 2023 01:33:03 +0000
Message-ID: <274565.c1859394919@nixpkgs.nixlore.dev>
In-Reply-To: <274565@nixpkgs.nixlore.dev>
References: <274565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274565#issuecomment-1859394919
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for explaining! in that case, i've confirmed that this PR does fix workflows like this:
```console
$ cd ~/src/nixpkgs
$ git checkout master
$ nix build '.#hare' -o hare-master
$ git checkout hare-crosscomp
$ nix build '.#hare' -o hare-cross

$ git clone https://git.sr.ht/~autumnull/haredo
$ cd haredo
$ sed -i 's/hare build/hare build -a aarch64/' bootstrap.sh
$ PATH=$PATH:$(pwd)/../hare-master/bin ./bootstrap.sh
  2/97 tasks completed (2%)Error: Command not found: aarch64-as
$ PATH=$PATH:$(pwd)/../hare-cross/bin ./bootstrap.sh
$ file bin/haredo
bin/haredo: ELF 64-bit LSB executable, ARM aarch64, version 1 (SYSV), statically linked, with debug_info, not stripped
```
