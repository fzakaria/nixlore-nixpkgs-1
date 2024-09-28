From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: fix seabios path
Date: Sat, 28 Sep 2024 20:15:05 +0000
Message-ID: <345172.c2380884131@nixpkgs.nixlore.dev>
In-Reply-To: <345172@nixpkgs.nixlore.dev>
References: <345172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345172#issuecomment-2380884131
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, that's right. `qubes-seabios` is packaged in qubes-packages PR, wanted firmware filename is "bios-256k.bin"

Add something like this to qubes-seabios:
```nix
passthru.firmware = "${finalAttrs.finalPackage}/share/seabios/bios-256k.bin";
```
and once we get the `firmware` attr in the main seabios package, it'll Just Work™ and is cleaner than another override.
