From: "MaxWipfli" <MaxWipfli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: verilator: 'zlib.h' file not found
Date: Wed, 22 Jul 2026 12:12:59 +0000
Message-ID: <385213.c5045623876@nixpkgs.nixlore.dev>
In-Reply-To: <385213@nixpkgs.nixlore.dev>
References: <385213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385213#issuecomment-5045623876
X-GitHub-Login: MaxWipfli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the correct solution for this would be to patch `$out/share/verilator/include/verilated.mk` to include compiler and linker flags that point directly to `zlib`, instead of "hoping" that the runtime environment will have them available. This could be done in a similar way that upstream currently allows setting `SYSTEMC_INCLUDE` and `SYSTEMC_LIBDIR` at configuration time, which are then embedded into the `Makefile` that is generated alongside the C++ files.

This is a general problem with packaging Verilator: In many places, upstream code assumes that the environment for building Verilator itself matches the environment when building the simulator binaries. For example, `ccache` will only be used for compiling simulator binaries when it is available when Verilator itself is being built. If I remember correctly, there is a similar issue with different compilers: The generated `Makefile`s for simulation binaries will use the same compiler (`g++` vs. `clang++`) that was used when building Verilator, and the warning flags passed to the C++ compiler may also be ones that are only supported by that compiler.

FYI: From version 5.050, Verilator additionally requires `lz4` for FST tracing, where there is the same problem.
