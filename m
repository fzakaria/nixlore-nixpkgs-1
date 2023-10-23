From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.fiona: 1.9.4.post1 -> 1.9.5
Date: Mon, 23 Oct 2023 12:37:37 +0000
Message-ID: <262886.c1775100648@nixpkgs.nixlore.dev>
In-Reply-To: <262886@nixpkgs.nixlore.dev>
References: <262886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262886#issuecomment-1775100648
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, it seems to fail on darwin:
```
FAIL: run_nc4_tests.sh
======================
*** Testing ncgen3 for netCDF-4.
*** creating netCDF-4 file c0_4.nc from c0.cdl...
dyld[87361]: Library not loaded: @rpath/libhdf5_hl.310.dylib
  Referenced from: <no uuid> /private/tmp/nix-build-netcdf-4.9.2.drv-0/netcdf-c-4.9.2/ncgen3/.libs/ncgen3
  Reason: tried: '/private/tmp/nix-build-netcdf-4.9.2.drv-0/netcdf-c-4.9.2/liblib/.libs/libhdf5_hl.310.dylib' (no such file), '/nix/store/w2vc36964qpm78gxi85x10fkkx2i23yi-swift-corefoundation-unstable-2018-09-14/Library/Frameworks/libhdf5_hl.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/w2vc36964qpm78gxi85x10fkkx2i23yi-swift-corefoundation-unstable-2018-09-14/Library/Frameworks/libhdf5_hl.310.dylib' (no such file), '/nix/store/w2vc36964qpm78gxi85x10fkkx2i23yi-swift-corefoundation-unstable-2018-09-14/Library/Frameworks/libhdf5_hl.310.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/w2vc36964qpm78gxi85x10fkkx2i23yi-swift-corefoundation-unstable-2018-09-14/Library/Frameworks/libhdf5_hl.310.dylib' (no such file), '/usr/local/lib/libhdf5_hl.310.dylib' (no such file), '/usr/lib/libhdf5_hl.310.dylib' (no such file, not in dyld cache)
./run_nc4_tests.sh: line 13: 87361 Abort trap: 6           ${NCGEN3} -k3 -b -o c0_4.nc ${ncgen3c0}
FAIL run_nc4_tests.sh (exit status: 134)
```
