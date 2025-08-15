From: "d-brasher" <d-brasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platomov-cpumicrocodes: init at 0-unstable-2025-05-12
Date: Fri, 15 Aug 2025 15:25:18 +0000
Message-ID: <413202.c3191796864@nixpkgs.nixlore.dev>
In-Reply-To: <413202@nixpkgs.nixlore.dev>
References: <413202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413202#issuecomment-3191796864
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello! I am the author of https://github.com/NixOS/nixpkgs/pull/336331.

Regarding the possible security issues, as far as I understand, on a Kernel > 6.13.6:
- If the microcode provided by the BIOS is more recent than the ones hardcoded in https://github.com/gregkh/linux/commit/c162ba4f45ab6ef3b7114af6fb419f1833f050c0, the signature of the firmware loaded by the Kernel will be securely verified. In this case there is no reason to worry about the crowdsourced images provided by this repo.
- Otherwise, the SHA of the loaded firmware must match one of the ones hardcoded in https://github.com/gregkh/linux/commit/c162ba4f45ab6ef3b7114af6fb419f1833f050c0, which are probably just the ones officially released by AMD itself. In this case, applying any of the images provided by this repo will fail.
- If the manufacturer is not providing a BIOS image with a more recent microcode, the (only?) option to update the microcode (mostly to patch vulnerabilities) is to _blindly_ use the ones provided in this repo by setting `microcode.amd_sha_check=off` and hoping that somebody else has verified them with a more recent BIOS. Forging microcode images is possible, as already mentioned.

In my opinion, I would leave the choice to the user (and I don't think that packing the images into `microcode/AuthenticAMD.bin` is a problem), as (if the user is running a kernel > 6.13.6) the user has to willingly disable a (poorly documented) security check in order to actually be at risk.
If the user is running a kernel < 6.13.6, then the risk is much higher.
I stopped updating https://github.com/NixOS/nixpkgs/pull/336331 just because my BIOS is too old and I couldn't test newer images properly.
