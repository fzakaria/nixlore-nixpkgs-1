From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gst_all_1.*,python3Packages.gst-python: 1.24.2 -> 1.24.3
Date: Mon, 27 May 2024 12:48:05 +0000
Message-ID: <313707.c2133414424@nixpkgs.nixlore.dev>
In-Reply-To: <313707@nixpkgs.nixlore.dev>
References: <313707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313707#issuecomment-2133414424
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked to staging-next for testing, failing to build `gst-plugins-rs` on macos 12 x86_64 - fails at the link stage?

```
...
"-dynamiclib" "-Wl,-dylib" "-nodefaultlibs" "-Wl,-install_name,/nix/store/m6whfrlqxbjzx83bwa9vvhfm38ikl89a-gst-plugins-rs-0.12.4/lib/libgstrav1e.dylib" "-Wl,-headerpad_max_install_names"
  = note: ld: in /private/tmp/nix-build-gst-plugins-rs-0.12.4.drv-0/source/build/target/x86_64-apple-darwin/release/deps/librav1e-ddfef1facd5cdfb4.rlib(cdef_avx2.o), in section __DATA,__const reloc 24: symbol index out of range
          clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
```

Incidentally this is running on a machine without AVX2, but it's not as though this is an illegal instruction error.
