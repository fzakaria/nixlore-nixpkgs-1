From: "ChrisOboe" <ChrisOboe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bambu-studio
Date: Mon, 30 Dec 2024 13:52:51 +0000
Message-ID: <369370.c2565513608@nixpkgs.nixlore.dev>
In-Reply-To: <369370@nixpkgs.nixlore.dev>
References: <369370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369370#issuecomment-2565513608
X-GitHub-Login: ChrisOboe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i applied this patch: https://patch-diff.githubusercontent.com/raw/boostorg/math/pull/993.patch from upstream boost to the nixpkgs boost180 used by bambo-studio. Now bambu-studio compiles but the linking fails: 

       > [100%] Linking CXX executable bambu-studio
       > /nix/store/j7p46r8v9gcpbxx89pbqlh61zhd33gzv-binutils-2.43.1/bin/ld: warning: libtbb.so.2, needed by /nix/store/yh9dva4nxd6aqazbv2yrx2mb6zbq00ba-openvdb-12.0.0/lib/libopenvdb.so, may conflict with libtbb.so.12
       > /nix/store/j7p46r8v9gcpbxx89pbqlh61zhd33gzv-binutils-2.43.1/bin/ld: warning: libboost_iostreams.so.1.86.0, needed by /nix/store/yh9dva4nxd6aqazbv2yrx2mb6zbq00ba-openvdb-12.0.0/lib/libopenvdb.so, may conflict with libboost_iostreams.so.1.80.0
       > /nix/store/j7p46r8v9gcpbxx89pbqlh61zhd33gzv-binutils-2.43.1/bin/ld: warning: libglapi.so.0, needed by /nix/store/frhp8rpzw7m95cnj74a7lb09mdwzzq7m-mesa-24.3.2-osmesa/lib/libOSMesa.so, not found (try using -rpath or -rpath-link)
       > /nix/store/j7p46r8v9gcpbxx89pbqlh61zhd33gzv-binutils-2.43.1/bin/ld: /nix/store/frhp8rpzw7m95cnj74a7lb09mdwzzq7m-mesa-24.3.2-osmesa/lib/libOSMesa.so: undefined reference to `_glapi_set_dispatch'
       > /nix/store/j7p46r8v9gcpbxx89pbqlh61zhd33gzv-binutils-2.43.1/bin/ld: /nix/store/frhp8rpzw7m95cnj74a7lb09mdwzzq7m-mesa-24.3.2-osmesa/lib/libOSMesa.so: undefined reference to `_glapi_get_dispatch_table_size'
       > /nix/store/j7p46r8v9gcpbxx89pbqlh61zhd33gzv-binutils-2.43.1/bin/ld: /nix/store/frhp8rpzw7m95cnj74a7lb09mdwzzq7m-mesa-24.3.2-osmesa/lib/libOSMesa.so: undefined reference to `_glapi_set_context'
       > /nix/store/j7p46r8v9gcpbxx89pbqlh61zhd33gzv-binutils-2.43.1/bin/ld: /nix/store/frhp8rpzw7m95cnj74a7lb09mdwzzq7m-mesa-24.3.2-osmesa/lib/libOSMesa.so: undefined reference to `_glapi_get_context'
       > /nix/store/j7p46r8v9gcpbxx89pbqlh61zhd33gzv-binutils-2.43.1/bin/ld: /nix/store/frhp8rpzw7m95cnj74a7lb09mdwzzq7m-mesa-24.3.2-osmesa/lib/libOSMesa.so: undefined reference to `_glapi_get_dispatch'
       > /nix/store/j7p46r8v9gcpbxx89pbqlh61zhd33gzv-binutils-2.43.1/bin/ld: /nix/store/frhp8rpzw7m95cnj74a7lb09mdwzzq7m-mesa-24.3.2-osmesa/lib/libOSMesa.so: undefined reference to `_glapi_get_proc_address'
       > /nix/store/j7p46r8v9gcpbxx89pbqlh61zhd33gzv-binutils-2.43.1/bin/ld: /nix/store/frhp8rpzw7m95cnj74a7lb09mdwzzq7m-mesa-24.3.2-osmesa/lib/libOSMesa.so: undefined reference to `_glapi_tls_Dispatch'
       > /nix/store/j7p46r8v9gcpbxx89pbqlh61zhd33gzv-binutils-2.43.1/bin/ld: /nix/store/frhp8rpzw7m95cnj74a7lb09mdwzzq7m-mesa-24.3.2-osmesa/lib/libOSMesa.so: undefined reference to `_glapi_tls_Context'
       > /nix/store/j7p46r8v9gcpbxx89pbqlh61zhd33gzv-binutils-2.43.1/bin/ld: /nix/store/frhp8rpzw7m95cnj74a7lb09mdwzzq7m-mesa-24.3.2-osmesa/lib/libOSMesa.so: undefined reference to `_glapi_add_dispatch'
       > collect2: error: ld returned 1 exit status
       
so there seems to be something more broken besides the gcc14 float128 thing.
