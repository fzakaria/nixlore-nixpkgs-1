From: "cameronyule" <cameronyule@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages.lldb: use debugserver on Darwin
Date: Wed, 07 May 2025 10:56:20 +0000
Message-ID: <374846.c2858114811@nixpkgs.nixlore.dev>
In-Reply-To: <374846@nixpkgs.nixlore.dev>
References: <374846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374846#issuecomment-2858114811
X-GitHub-Login: cameronyule
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reckenrode I ran into this today while attempting to get [Doom Emacs](https://github.com/doomemacs/doomemacs), [dape](https://github.com/svaante/dape), and [lldb-dap](https://lldb.llvm.org/resources/lldbdap.html) working on Darwin without requiring a full install of Xcode solely for the `debugserver` binary. As an alternative to using a precompiled binary – e.g. from [codelldb](https://github.com/vadimcn/codelldb) in this PR – I was able to [build the binary](https://lldb.llvm.org/resources/build.html) from the lldb sources.

The steps were:

1. Generate the code signing certificate, for which [LLDB provide a script](https://lldb.llvm.org/resources/build.html#code-signing-on-macos).
2. Verify the certificate is on the keychain with `security find-certificate`.
3. Configure and build LLDB using [the suggested configuration](https://lldb.llvm.org/resources/build.html#common-configurations-on-macos) for Darwin. (This used `cmake` and `ninja`.)
4. Set `LLDB_DEBUGSERVER_PATH` to the location of the resulting `debugserver` binary.

I'm new to Nix, but do you think the [Nixpkgs derivation for LLDB](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/llvm/common/lldb/default.nix) could be updated to encode the above steps and provide a functioning `debugserver` to Darwin users by default? Currently the derivation [sets `LLDB_USE_SYSTEM_DEBUGSERVER`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/llvm/common/lldb/default.nix#L185) which means Darwin users must either install Xcode, or do as I've done above and build `debugserver` from source.

I'm going to try and write a derivation to build `debugserver` which I can include in my dotfiles to keep my setup reproducible, but was curious whether you thought the main Nixpkgs derivation could/should be changed.
