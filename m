From: "theoparis" <theoparis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang++ --print-file-name does not find libc++.modules.json with libcxxStdenv which is used by Cmake to enable std module support
Date: Sat, 19 Apr 2025 06:28:11 +0000
Message-ID: <370217.c2816567965@nixpkgs.nixlore.dev>
In-Reply-To: <370217@nixpkgs.nixlore.dev>
References: <370217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370217#issuecomment-2816567965
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you prefer not to patch CMake, I’ve found another workaround for this issue. Check out [this repository](https://github.com/gen740/NixCmakeImportStd).
>
> The key trick is to pass `-B<path/to/libc++>/lib` to `NIX_CFLAGS_COMPILE`.

I tried adding this but with a devShell it resulted in __config not being found. I had to use this instead:
```nix
  NIX_CFLAGS_COMPILE = "-B${llvmPackages_latest.libcxx}/lib -I${llvmPackages_latest.libcxx.dev}/include/c++/v1";
```
