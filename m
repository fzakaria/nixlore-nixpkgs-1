From: "cillynder" <cillynder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `clang -nostdinc` generates spurious unuused command line argument warnings
Date: Fri, 14 Mar 2025 14:05:45 +0000
Message-ID: <368850.c2724807173@nixpkgs.nixlore.dev>
In-Reply-To: <368850@nixpkgs.nixlore.dev>
References: <368850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368850#issuecomment-2724807173
X-GitHub-Login: cillynder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had some luck finding a workaround and getting a LLVM kernel built by overriding clang and removing the flag.
```nix
clangVersion = lib.versions.major llvmPackages.libclang.version;
cc = llvmPackages.stdenv.cc.override {
  bintools = llvmPackages.bintools;
  extraBuildCommands = ''
    substituteInPlace "$out/nix-support/cc-cflags" --replace " -nostdlibinc" ""
    echo " -resource-dir=${llvmPackages.libclang.lib}/lib/clang/${clangVersion}" >> $out/nix-support/cc-cflags
  '';
};
```
I also had to add -resource-dir so clang can find its stdlib headers again; I'm not quite sure if this is directly related to the mentioned commit or is a side-effect of another unrelated commit.

Do note however that to get the kernel compiled, only overriding clang in the kernel's stdenv is not enough. The kernel depends on rust-bindgen, which builds using its own clang. I couldn't find a way to override this dependency from `buildLinux`, so I had to use an overlay to override `rust-bindgen-unwrapped`'s clang with the same expression as above.
