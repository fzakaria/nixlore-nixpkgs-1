From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OVMF `passthru.firmware`: MMIO emulation failed
Date: Mon, 13 Jan 2025 13:09:30 +0000
Message-ID: <373416.c2587064203@nixpkgs.nixlore.dev>
In-Reply-To: <373416@nixpkgs.nixlore.dev>
References: <373416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373416#issuecomment-2587064203
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, the issue could be the misaligned OVMF image. Relevant snippet from the mailing list thread:

> Seems like the root cause of the issue is supplying ovmf image of non-aligned size.
>
> (OVMF_MAXOFFSET is 0FFFFFh, bios_length is 1920Kb in our case)
>
> ```
> uint64_t addr = OVMF_END - ((bios_length + OVMF_MAXOFFSET) & ~OVMF_MAXOFFSET);
> uint64_t ovmf_end = addr + bios_length;
> ```
>
> -- this code expects `bios_length` to be aligned to 1MB boundary, otherwise it won't be written next to 4Gb boundary. In this case bios image actually written to the address (4GB - 2MB), while its length is less than 2MB.
> Due to this, high memory copy of the BIOS appears shifted down. And `mem_hole_populate_ram()` leaves gap between (4GB - 2MB + 1920Kb) and 4GB. So when it jumps from 16bit F-seg to PM32 linear address space via jmp far 10h:0FFFFFF5Ch, there is no RAM mapped here, hence MMIO. 
>
> A proper OVMF build (with ovmf_code_ia32.bin and ovmf_vars_ia32.bin merging) will likely fix the issue, but above code looks a bit strange anyway -- it does 1MB alignment, but if there was actual alignment, the BIOS will be loaded to the wrong address, not near 4GB boundary.

## Maintainer notifications:

### @NixOS/xen-project
@CertainLach 
@hehongbo 

### OVMF
@adamcstephens 
@RaitoBezarius
@mjoerg
