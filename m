From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMFFull: remove legacy CSM attribute, add `tlsSupport`
Date: Thu, 21 Dec 2023 16:39:43 +0000
Message-ID: <272340.c1866621557@nixpkgs.nixlore.dev>
In-Reply-To: <272340@nixpkgs.nixlore.dev>
References: <272340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272340#issuecomment-1866621557
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry it slipped my mind.

So let me rehash my PoV.

Currently, we build with UEFI with CSM, CSM was historically made to enable easier transitions from the x86 BIOS world to the x86 UEFI world. It relies on SeaBIOS, a very specific (and non-realistic) version of x86 BIOS.

CSM makes Secure Boot invalid by essence, all BIOS will force-disable CSM in presence of security features, therefore it makes sense that OVMFSecure cannot have CSM.

On the other hand, OVMFull is supposed to contain all reasonable features of OVMF, in presence of CSM, this is mutually exclusive with the TPM and the Secure Boot feature (even the HTTPS feature if you are very paranoid).

Then, what is the usecase of OVMF? We use it in our NixOS tests to perform testing, and people may use it for their VMs. 

Those contexts have no need for SeaBIOS emulation feature so except if someone can come to us and say "hey, I use CSM because I work on this piece of stuff", I am not really inclined to support an imaginary usecase that might not exist anymore in 2023.

Thus, I would see the new OVMF sets like this:

- OVMF: default feature set of IPv6, and nothing else
- OVMFFull: IPv6, Secure Boot, TPM2, HTTP, HTTPS support, no CSM

In this world, OVMFSecure is exactly OVMFFull.

If people insist, we can have OVMFInsecure which enables CSM with the rest of the features, but I would like to be marked as it is, that is, **insecure**.
