From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Thu, 08 Aug 2024 00:13:36 +0000
Message-ID: <324911.c2274584624@nixpkgs.nixlore.dev>
In-Reply-To: <324911@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#issuecomment-2274584624
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, w.r.t. UKI:

- We run `objdump -h xen.efi | perl -ane '/\.pad/ && printf "0x%016x\n", hex($F[2]) + hex($F[3])'` in the `xen.efi` inside the /nix/store to determine the `.pad` section. (From the [Xen docs](https://xenbits.xenproject.org/docs/unstable/misc/efi.html))
- We take that value and input it here:
  ```bash
  objcopy \
    --add-section .config=$PATHTOXENCFG # The configuration file path
    --change-section-vma .config=$VALUEOFLASTCOMMAND # The binary padding
    /nix/store/...xen/boot/xen.efi # The R/O xen.efi we read from.
    /boot/EFI/nixos/xen-$profile-generation-$num-specialisation-$name.efi # The final UKI we write to.
  ```
Easy, but adding `perl` to the mix is nasty, and `xen.cfg` will need to be a temporary file in /tmp.
