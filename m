From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bambu-studio: add patches for Boost 1.86
Date: Sun, 29 Dec 2024 11:46:33 +0000
Message-ID: <359120.c2564698341@nixpkgs.nixlore.dev>
In-Reply-To: <359120@nixpkgs.nixlore.dev>
References: <359120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359120#issuecomment-2564698341
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff LGTM, but it seems like some changes with Mesa are breaking the build. If I build the branch as-is it's fine, but rebased onto nixpkgs `master` this happens:

```
       > /nix/store/j7p46r8v9gcpbxx89pbqlh61zhd33gzv-binutils-2.43.1/bin/ld: warning: libtbb.so.2, needed by /nix/store/yh9dva4nxd6aqazbv2yrx2mb6zbq00ba-openvdb-12.0.0/lib/libopenvdb.so, may conflict with libtbb.so.12
       > /nix/store/j7p46r8v9gcpbxx89pbqlh61zhd33gzv-binutils-2.43.1/bin/ld: warning: libglapi.so.0, needed by /nix/store/iar2mvmwp7b0j20pg38ka20wbcfck65b-mesa-24.3.2-osmesa/lib/libOSMesa.so, not found (try using -rpath or -rpath-link)
       > /nix/store/j7p46r8v9gcpbxx89pbqlh61zhd33gzv-binutils-2.43.1/bin/ld: /nix/store/iar2mvmwp7b0j20pg38ka20wbcfck65b-mesa-24.3.2-osmesa/lib/libOSMesa.so: undefined reference to `_glapi_set_dispatch'
       > /nix/store/j7p46r8v9gcpbxx89pbqlh61zhd33gzv-binutils-2.43.1/bin/ld: /nix/store/iar2mvmwp7b0j20pg38ka20wbcfck65b-mesa-24.3.2-osmesa/lib/libOSMesa.so: undefined reference to `_glapi_get_dispatch_table_size'
       > /nix/store/j7p46r8v9gcpbxx89pbqlh61zhd33gzv-binutils-2.43.1/bin/ld: /nix/store/iar2mvmwp7b0j20pg38ka20wbcfck65b-mesa-24.3.2-osmesa/lib/libOSMesa.so: undefined reference to `_glapi_set_context'
       > /nix/store/j7p46r8v9gcpbxx89pbqlh61zhd33gzv-binutils-2.43.1/bin/ld: /nix/store/iar2mvmwp7b0j20pg38ka20wbcfck65b-mesa-24.3.2-osmesa/lib/libOSMesa.so: undefined reference to `_glapi_get_context'
       > /nix/store/j7p46r8v9gcpbxx89pbqlh61zhd33gzv-binutils-2.43.1/bin/ld: /nix/store/iar2mvmwp7b0j20pg38ka20wbcfck65b-mesa-24.3.2-osmesa/lib/libOSMesa.so: undefined reference to `_glapi_get_dispatch'
       > /nix/store/j7p46r8v9gcpbxx89pbqlh61zhd33gzv-binutils-2.43.1/bin/ld: /nix/store/iar2mvmwp7b0j20pg38ka20wbcfck65b-mesa-24.3.2-osmesa/lib/libOSMesa.so: undefined reference to `_glapi_get_proc_address'
       > /nix/store/j7p46r8v9gcpbxx89pbqlh61zhd33gzv-binutils-2.43.1/bin/ld: /nix/store/iar2mvmwp7b0j20pg38ka20wbcfck65b-mesa-24.3.2-osmesa/lib/libOSMesa.so: undefined reference to `_glapi_tls_Dispatch'
       > /nix/store/j7p46r8v9gcpbxx89pbqlh61zhd33gzv-binutils-2.43.1/bin/ld: /nix/store/iar2mvmwp7b0j20pg38ka20wbcfck65b-mesa-24.3.2-osmesa/lib/libOSMesa.so: undefined reference to `_glapi_tls_Context'
       > /nix/store/j7p46r8v9gcpbxx89pbqlh61zhd33gzv-binutils-2.43.1/bin/ld: /nix/store/iar2mvmwp7b0j20pg38ka20wbcfck65b-mesa-24.3.2-osmesa/lib/libOSMesa.so: undefined reference to `_glapi_add_dispatch'
       > collect2: error: ld returned 1 exit status
```

Looks like orca-slicer will need its own patching for GCC 14 as it fails on a totally different error, but it's already broken so that's neither here nor there.

(Though the build works fine before rebasing, the resulting build from before rebasing has the interesting property that it can't seem to initialize EGL unless I force it to use llvmpipe; this seems rather odd and I'm not sure what's going on there. I can only imagine it is also somehow related to why the build is currently failing.)
