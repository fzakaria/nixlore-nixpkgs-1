From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rPackages.terra on darwin
Date: Thu, 18 Apr 2024 10:14:27 +0000
Message-ID: <305013.c2063517418@nixpkgs.nixlore.dev>
In-Reply-To: <305013@nixpkgs.nixlore.dev>
References: <305013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305013#issuecomment-2063517418
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding libtiff results in following error:

```
last 25 log lines:
       > checking for stdlib.h... yes
       > checking for string.h... yes
       > checking for inttypes.h... yes
       > checking for stdint.h... yes
       > checking for strings.h... yes
       > checking for sys/stat.h... yes
       > checking for sys/types.h... yes
       > checking for unistd.h... yes
       > checking for gdal.h... yes
       > checking GDAL: linking with --libs only... yes
       > checking GDAL: /nix/store/fxcm05ffff86lrbv8vpc81csi0im35b3-gdal-3.8.5/share/gdal/pcs.csv readable... no
       > checking GDAL: checking whether PROJ is available for linking:... yes
       > checking GDAL: checking whether PROJ is available for running:... yes
       > configure: GDAL: 3.8.5
       > configure: pkg-config proj exists, will use it
       > configure: using proj.h.
       > Package libcurl was not found in the pkg-config search path.
       > Perhaps you should add the directory containing `libcurl.pc'
       > to the PKG_CONFIG_PATH environment variable
       > Package 'libcurl', required by 'proj', not found
       > configure: PROJ: 9.4.0
       > checking PROJ: checking whether PROJ and sqlite3 are available for linking:... no
       > configure: error: libproj or sqlite3 not found in standard or given locations.
       > ERROR: configuration failed for package ‘terra’
       > * removing ‘/nix/store/9gf7qax1bpwznzlrwkw9bibj66ba4zhh-r-terra-1.7-71/library/terra’
       For full logs, run 'nix log /nix/store/753smqyz9x2r879wmbbpj3jz2bfpds49-r-terra-1.7-71.drv'.
error: 1 dependencies of derivation '/nix/store/s2xl3gnxjas8ma3n8dwy7gxpfi13avql-nix-shell.drv' failed to build
Error: Process completed with exit code 1.
```

now also trying by adding `pkgs.curl.dev`.
