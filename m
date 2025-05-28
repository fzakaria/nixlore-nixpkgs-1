From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup: fix tests on zfs
Date: Wed, 28 May 2025 08:36:56 +0000
Message-ID: <404279.c2915461089@nixpkgs.nixlore.dev>
In-Reply-To: <404279@nixpkgs.nixlore.dev>
References: <404279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404279#issuecomment-2915461089
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build cryptsetup

FYI @RossComputerGuy the code looks good but before we merge, we may want extra scrutiny on these storepaths that ofborg mentioned:

`error: build of '/nix/store/4bmn5qql7gav0rbivfa07g8pi315llhj-vm-test-run-installer-luksroot-format1.drv', '/nix/store/81mdq5q5jypx36yd0dz9k6f6f85vjjak-vm-test-run-installer-luksroot-format2.drv', '/nix/store/j3nw805sm4vnwqsk890amiglsw43iyfz-vm-test-run-installer-luksroot-format1.drv' failed`

Note that this is three attributes under `nixosTests.installer`:

- nix-build -A nixosTests.installer.luksroot
- nix-build -A nixosTests.installer.luksroot-format1
- nix-build -A nixosTests.installer.luksroot-format2
