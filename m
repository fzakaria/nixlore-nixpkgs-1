From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tpm2: check kernel config if TCG_CRB is available
Date: Mon, 07 Jul 2025 10:30:23 +0000
Message-ID: <423032.c3044375790@nixpkgs.nixlore.dev>
In-Reply-To: <423032@nixpkgs.nixlore.dev>
References: <423032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423032#issuecomment-3044375790
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm can you instead actually figure out what needs to be enabled for TPM2 support on rpi4 and change the kernel config accordingly? This fixes the build error but it doesn't fix the module.  I think `tpm2-tis` should always be enabled. A kernel without it is not gonna support TPM2 in general iirc.  You need to fix your kernel config instead. The fact that this errors out is actually useful. It's telling you you're trying to use TPM2 module on a kernel that doesn't support TPM2.
