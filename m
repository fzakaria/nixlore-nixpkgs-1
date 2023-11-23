From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] edk2 cross fix
Date: Thu, 23 Nov 2023 19:20:41 +0000
Message-ID: <269238.c1824839831@nixpkgs.nixlore.dev>
In-Reply-To: <269238@nixpkgs.nixlore.dev>
References: <269238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269238#issuecomment-1824839831
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LunNova I added one more commit, which fixing following OVMF issue:
```
OVMF-aarch64-unknown-linux-gnu> /build/edk2-unvendored-src/BaseTools/BinWrappers/PosixLike/VfrCompile: line 18: /build/edk2-unvendored-src/BaseTools/Source/C/bin/VfrCompile: cannot execute binary file: Exec format error
OVMF-aarch64-unknown-linux-gnu> /build/edk2-unvendored-src/BaseTools/BinWrappers/PosixLike/VfrCompile: line 18: /build/edk2-unvendored-src/BaseTools/Source/C/bin/VfrCompile: Success
OVMF-aarch64-unknown-linux-gnu> /build/edk2-unvendored-src/BaseTools/BinWrappers/PosixLike/VfrCompile: line 18: /build/edk2-unvendored-src/BaseTools/Source/C/bin/VfrCompile: cannot execute binary file: Exec format error
OVMF-aarch64-unknown-linux-gnu> /build/edk2-unvendored-src/BaseTools/BinWrappers/PosixLike/VfrCompile: line 18: /build/edk2-unvendored-src/BaseTools/Source/C/bin/VfrCompile: Success
OVMF-aarch64-unknown-linux-gnu> make: *** [GNUmakefile:300: /build/edk2-unvendored-src/Build/ArmVirtQemu-AARCH64/RELEASE_GCC5/AARCH64/MdeModulePkg/Library/FileExplorerLib/FileExplorerLib/DEBUG/FileExplorerVfr.c] Error 126
OVMF-aarch64-unknown-linux-gnu> /build/edk2-unvendored-src/BaseTools/BinWrappers/PosixLike/VfrCompile: line 18: /build/edk2-unvendored-src/BaseTools/Source/C/bin/VfrCompile: cannot execute binary file: Exec format error
OVMF-aarch64-unknown-linux-gnu> /build/edk2-unvendored-src/BaseTools/BinWrappers/PosixLike/VfrCompile: line 18: /build/edk2-unvendored-src/BaseTools/Source/C/bin/VfrCompile: Success
OVMF-aarch64-unknown-linux-gnu> make: *** [GNUmakefile:300: /build/edk2-unvendored-src/Build/ArmVirtQemu-AARCH64/RELEASE_GCC5/AARCH64/MdeModulePkg/Library/DeviceManagerUiLib/DeviceManagerUiLib/DEBUG/DeviceManagerVfr.c] Error 126
OVMF-aarch64-unknown-linux-gnu> /build/edk2-unvendored-src/BaseTools/BinWrappers/PosixLike/VfrCompile: line 18: /build/edk2-unvendored-src/BaseTools/Source/C/bin/VfrCompile: cannot execute binary file: Exec format error
OVMF-aarch64-unknown-linux-gnu> /build/edk2-unvendored-src/BaseTools/BinWrappers/PosixLike/VfrCompile: line 18: /build/edk2-unvendored-src/BaseTools/Source/C/bin/VfrCompile: Success
OVMF-aarch64-unknown-linux-gnu> make: *** [GNUmakefile:300: /build/edk2-unvendored-src/Build/ArmVirtQemu-AARCH64/RELEASE_GCC5/AARCH64/MdeModulePkg/Library/BootManagerUiLib/BootManagerUiLib/DEBUG/BootManagerVfr.c] Error 126
```

But I not sure yet, if resulting OVMF binaries works.
