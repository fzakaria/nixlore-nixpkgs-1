From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.patchNupkgs: fix patchelf usage
Date: Thu, 05 Dec 2024 20:19:13 +0000
Message-ID: <361450.c2521313424@nixpkgs.nixlore.dev>
In-Reply-To: <361450@nixpkgs.nixlore.dev>
References: <361450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361450#issuecomment-2521313424
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it seems my initial thought that the assertion failure on #361077 came from the interpreter overriding, but it is instead coming from the `--add-needed` line instead.

I'll just make this whole thing ignore ELFs that don't have interpreters instead and open an issue in `patchelf` repo reporting this.

The only difference I could find between both is that one doesn't have an interpreter so that's the only option I see:
```console
$ nix-shell -p binutils --run 'readelf --file-header contentFiles/any/any/workers/dotnet-isolated/bin/FunctionsNetHost.dbg'
ELF Header:
  Magic:   7f 45 4c 46 02 01 01 00 00 00 00 00 00 00 00 00 
  Class:                             ELF64
  Data:                              2's complement, little endian
  Version:                           1 (current)
  OS/ABI:                            UNIX - System V
  ABI Version:                       0
  Type:                              DYN (Shared object file)
  Machine:                           Advanced Micro Devices X86-64
  Version:                           0x1
  Entry point address:               0x161c0
  Start of program headers:          64 (bytes into file)
  Start of section headers:          34132072 (bytes into file)
  Flags:                             0x0
  Size of this header:               64 (bytes)
  Size of program headers:           56 (bytes)
  Number of program headers:         12
  Size of section headers:           64 (bytes)
  Number of section headers:         49
  Section header string table index: 48
readelf: Error: Unable to find program interpreter name
$ nix-shell -p binutils --run 'readelf --file-header contentFiles/any/any/workers/dotnet-isolated/bin/FunctionsNetHost'    
ELF Header:
  Magic:   7f 45 4c 46 02 01 01 00 00 00 00 00 00 00 00 00 
  Class:                             ELF64
  Data:                              2's complement, little endian
  Version:                           1 (current)
  OS/ABI:                            UNIX - System V
  ABI Version:                       0
  Type:                              DYN (Position-Independent Executable file)
  Machine:                           Advanced Micro Devices X86-64
  Version:                           0x1
  Entry point address:               0x161c0
  Start of program headers:          64 (bytes into file)
  Start of section headers:          12158360 (bytes into file)
  Flags:                             0x0
  Size of this header:               64 (bytes)
  Size of program headers:           56 (bytes)
  Number of program headers:         12
  Size of section headers:           64 (bytes)
  Number of section headers:         37
  Section header string table index: 36
```
