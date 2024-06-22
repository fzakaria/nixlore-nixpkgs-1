From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsLLVM.linux
Date: Sat, 22 Jun 2024 06:05:34 +0000
Message-ID: <321667.c2183827498@nixpkgs.nixlore.dev>
In-Reply-To: <321667@nixpkgs.nixlore.dev>
References: <321667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321667#issuecomment-2183827498
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossComputerGuy Found your error here with the logs you provided:
```
  CC [M]  drivers/acpi/acpi_extlog.mod.o
  LD      arch/x86/boot/setup.elf
x86_64-unknown-linux-gnu-ld: error: ../arch/x86/boot/setup.ld:15: unable to move location counter backward for: .bstext
x86_64-unknown-linux-gnu-ld: error: ../arch/x86/boot/setup.ld:15: unable to move location counter backward for: .bstext
x86_64-unknown-linux-gnu-ld: error: ../arch/x86/boot/setup.ld:15: unable to move location counter backward for: .bstext
make[2]: *** [../arch/x86/boot/Makefile:107: arch/x86/boot/setup.elf] Error 1
make[1]: *** [../arch/x86/Makefile:283: bzImage] Error 2
make[1]: *** Waiting for unfinished jobs....
  CC [M]  drivers/acpi/acpi_configfs.mod.o
  CC [M]  drivers/clk/xilinx/xlnx_vcu.mod.o
  CC [M]  drivers/clk/clk-cdce706.mod.o
  CC [M]  drivers/clk/clk-cs2000-cp.mod.o
  CC [M]  drivers/clk/clk-lmk04832.mod.o
  CC [M]  drivers/clk/clk-max9485.mod.o
```
