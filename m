From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] iperf2 2.2.0 update
Date: Sun, 09 Jun 2024 20:20:04 +0000
Message-ID: <318618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318618
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

- Update iperf2 2.1.4 (18 August 2021) to latest 2.2.0 version
-- Please note the existing version of iperf2 crashes for me on Linux x86
- Prefer iperf2 over iper3, which is potentially slightly controversial, so here's the reasons why:
-- https://iperf2.sourceforge.io/IperfCompare.html

## Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

This is my first nixpkgs pull request, so I tried to follow the instructions.  I cloned the repo into a folder and did the rebuild, and it looks good.
```
sudo nixos-rebuild switch -I nixpkgs=/home/das/nixpkgs

[das@nixos:~]$ iperf2 --version
iperf version 2.2.0 (10 April 2024) pthreads

[das@nixos:~]$ which iperf2
/run/current-system/sw/bin/iperf2

[das@nixos:~]$ iperf --version
iperf version 2.2.0 (10 April 2024) pthreads

[das@nixos:~]$ uname -a
Linux nixos 6.6.32 #1-NixOS SMP PREEMPT_DYNAMIC Sat May 25 14:22:56 UTC 2024 x86_64 GNU/Linux

[das@nixos:~]$ date
Sun Jun  9 12:58:29 PM PDT 2024

[das@nixos:~]$ cd nixpkgs/

[das@nixos:~/nixpkgs]$ git rev-parse HEAD
1b8293b45bf9064bf871e24ae6aebbb2b7eb1793

```
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))

Test on linux only

I have been testing iperf2 2.20 on linux for several weeks now, doing a manual install.
```
#!/usr/bin/bash

wget https://sourceforge.net/projects/iperf2/files/iperf-2.2.0.tar.gz/download
mv ./download ./iperf-2.2.0.tar.gz

tar zxf ./iperf-2.2.0.tar.gz
cd iperf-2.2.0 || exit

# git clone https://git.code.sf.net/p/iperf2/code iperf2-code
# cd iperf2-code || exit
./configure
make
echo "sudo make install"       <--- manual install
```
Thanks in advance
Dave

---
GitHub: https://github.com/NixOS/nixpkgs/pull/318618
base-commit: b98e90213da83b7a45732388acd13b0997609c06
