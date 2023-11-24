From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcachefs: can't mount multi-device FS by UUID
Date: Fri, 24 Nov 2023 00:37:08 +0000
Message-ID: <269401.c1825023415@nixpkgs.nixlore.dev>
In-Reply-To: <269401@nixpkgs.nixlore.dev>
References: <269401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269401#issuecomment-1825023415
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chayleaf yeah systemd doesn't support the multidevice string stuff, been an open issue for a few years, I boot multidevice, non-encrypted using UUID= syntax and haven't seen any issues yet, so it's more of an issue with encryption, unlock probably needs UUID support, I would recommend using bcachefs on-top of LUKS for now, bcachefs hasn't been audited, and there's a few holes like the superblock is plain and has a simple crc not a hmac applied, and nocow doesn't encrypt because it's fundimentally at odds with how bcachefs does encryption. make sure you've cherry picked all of the bcachefs patches for nixpkgs, from either master or not. bcachefs-tools needs heaps of work, I already pushed a patch to the kernel adding a replacement for that god-awful gag hack that doesn't work.
