From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Enable MS-compatible secure boot with OVMF
Date: Tue, 30 Jan 2024 20:44:03 +0000
Message-ID: <284874.c1917861371@nixpkgs.nixlore.dev>
In-Reply-To: <284874@nixpkgs.nixlore.dev>
References: <284874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284874#issuecomment-1917861371
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @baloo It can't be right that it's impossible to update EFI vars, since the script that generates the variables template works by launching a qemu VM and running a firmware program to update them, and my Windows VM is able to update the boot order. Where are you seeing this issue?

The moment secureboot is turned on, the SMM handler for qemu seems to make it impossible to update variables.
That occurs with lanzaboote test suite (when pulling changes from #284925) :
```
nix build 'github:baloo/lanzaboote/baloo/qemu-smm#checks.x86_64-linux.basic' -j 12 -L
```
