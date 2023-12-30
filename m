From: "alexshpilkin" <alexshpilkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS won't resume from `swapDevice` if `boot.initrd.systemd` is enabled
Date: Sat, 30 Dec 2023 14:43:14 +0000
Message-ID: <273053.c1872540583@nixpkgs.nixlore.dev>
In-Reply-To: <273053@nixpkgs.nixlore.dev>
References: <273053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273053#issuecomment-1872540583
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I'm currently using the following simple workaround for when there is in fact only one swap device in the system and no guessing by the initrd should be necessary:

```nix
boot.resumeDevice =
  lib.mkIf (builtins.length config.swapDevices == 1) (builtins.head config.swapDevices).device;
```
