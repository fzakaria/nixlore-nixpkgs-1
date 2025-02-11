From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OVMF output is affected by gcc.arch/tune
Date: Tue, 11 Feb 2025 17:26:04 +0000
Message-ID: <381223.c2651533016@nixpkgs.nixlore.dev>
In-Reply-To: <381223@nixpkgs.nixlore.dev>
References: <381223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381223#issuecomment-2651533016
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I have set the `gcc.arch` for my system. OVMF being built with this setting causes all qemu instances that use OVMF to need a cpu type that has all the features targetd by the `gcc.arch` setting. This just happens to also screw up the qemu invocation that OVMF calls to generate the MS vars file: https://sources.debian.org/src/edk2/2024.11-5/debian/edk2-vars-generator.py/#L122

So essentially setting the system `gcc.arch` requires any VMs run on that host to also have SSE/AVX/etc. enabled via the qemu `-cpu` flag, if they use OVMF.
