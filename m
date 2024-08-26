From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] naja: 0-unstable-2024-07-21 -> 0-unstable-2024-08-27, fix darwin
Date: Mon, 26 Aug 2024 21:32:28 +0000
Message-ID: <337288.c2311137531@nixpkgs.nixlore.dev>
In-Reply-To: <337288@nixpkgs.nixlore.dev>
References: <337288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337288#issuecomment-2311137531
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-337288]$ naja_edit
dyld[5125]: Library not loaded: /nix/store/g18scccf81dz77nmdamzqlvp3ghhiln1-naja-0-unstable-2024-07-21-lib/lib/libnaja_snl_pyloader.dylib
  Referenced from: <4B42EBF8-B527-34D9-BC05-B1313E8489D0> /nix/store/x9rhghpp6f6fainmj6mg5z6rd0g8xdsj-naja-0-unstable-2024-07-21/bin/naja_edit
  Reason: tried: '/nix/store/g18scccf81dz77nmdamzqlvp3ghhiln1-naja-0-unstable-2024-07-21-lib/lib/libnaja_snl_pyloader.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/g18scccf81dz77nmdamzqlvp3ghhiln1-naja-0-unstable-2024-07-21-lib/lib/libnaja_snl_pyloader.dylib' (no such file), '/nix/store/g18scccf81dz77nmdamzqlvp3ghhiln1-naja-0-unstable-2024-07-21-lib/lib/libnaja_snl_pyloader.dylib' (no such file), '/usr/local/lib/libnaja_snl_pyloader.dylib' (no such file), '/usr/lib/libnaja_snl_pyloader.dylib' (no such file, not in dyld cache)
Abort trap: 6
```
```
[nix-shell:~/.cache/nixpkgs-review/pr-337288]$ ls /nix/store/x9rhghpp6f6fainmj6mg5z6rd0g8xdsj-naja-0-unstable-2024-07-21/lib/
total 904K
dr-xr-xr-x 4 root wheel  128 Jan  1  1970 .
dr-xr-xr-x 3 root wheel   96 Jan  1  1970 ..
-r--r--r-- 1 root wheel 628K Jan  1  1970 libcpptrace.a
-r--r--r-- 1 root wheel 276K Jan  1  1970 libnaja_verilog.a

[nix-shell:~/.cache/nixpkgs-review/pr-337288]$ ls /nix/store/g18scccf81dz77nmdamzqlvp3ghhiln1-naja-0-unstable-2024-07-21-lib/lib/
total 4,7M
dr-xr-xr-x 11 root wheel  352 Jan  1  1970 .
dr-xr-xr-x  6 root wheel  192 Jan  1  1970 ..
-r-xr-xr-x  1 root wheel 829K Jan  1  1970 libnaja_core.dylib
-r-xr-xr-x  1 root wheel 112K Jan  1  1970 libnaja_dnl.dylib
-r-xr-xr-x  1 root wheel 831K Jan  1  1970 libnaja_opt.dylib
-r-xr-xr-x  1 root wheel 1,1M Jan  1  1970 libnaja_snl.dylib
-r-xr-xr-x  1 root wheel 358K Jan  1  1970 libnaja_snl_pyloader.dylib
-r-xr-xr-x  1 root wheel 598K Jan  1  1970 libnaja_snl_python.dylib
-r-xr-xr-x  1 root wheel 975K Jan  1  1970 libnaja_snl_verilog.dylib
-r-xr-xr-x  1 root wheel  67K Jan  1  1970 libnaja_snl_visual.dylib
dr-xr-xr-x  3 root wheel   96 Jan  1  1970 python
```
Upstream [does not use `GNUInstallDirs`](https://github.com/search?q=repo%3Anajaeda%2Fnaja+%22DESTINATION+lib%22&type=code), so the splitting into outputs isn't done automatically by CMake. This either needs some fixing (either within the CMake script so it includes [`GNUInstallDirs`](https://cmake.org/cmake/help/latest/module/GNUInstallDirs.html?highlight=gnuinstalldirs) and uses `CMAKE_INSTALL_*DIR` for install destinations, or a `postInstall` code that moves the libs and sorts out any dependency cycles) or the multi-output setup should be dropped so this "JustWorks :tm:" as upstream intended.

Edit: For a really quick hack:
```nix
# Wrong install names
  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
    for badLib in $out/lib/lib*.dylib; do
      install_name_tool -change "$lib"/lib/"$(basename "$badLib")" "$badLib" $out/bin/naja_edit
    done
  '';
```
```
-f: required.
Usage: naja_edit [--help] [--version] --from_format VAR [--to_format VAR] --input VAR... [--output VAR] [--primitives VAR] [--dump_primitives VAR] [--pre_edit VAR] [--post_edit VAR] [--apply VAR]

Edit gate level netlists using python script and apply optimizations

Optional arguments:
  -h, --help             shows help message and exits 
  -v, --version          prints version information and exits 
  -f, --from_format      from/input format [required]
  -t, --to_format        to/output format 
  -i, --input            input netlist paths [required] [may be repeated]
  -o, --output           output netlist 
  -p, --primitives       input primitives 
  -d, --dump_primitives  dump primitives library in verilog 
  -e, --pre_edit         edit netlist using python script after loading netlist and before applying optimizations 
  -z, --post_edit        edit netlist using python script after optimizations and before dumping netlist 
  -a, --apply            apply optimization: dle (remove loadless logic), all (all optimizations)
```
