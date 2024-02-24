From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git.libcxxabi: unbreak on x86_64-darwin
Date: Sat, 24 Feb 2024 04:26:41 +0000
Message-ID: <291045.c1962248675@nixpkgs.nixlore.dev>
In-Reply-To: <291045@nixpkgs.nixlore.dev>
References: <291045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291045#issuecomment-1962248675
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay, I'll rebase the patch then.

there is just one erroneous space. i rebased the patch.
[0001-darwin-10.12-mbstate_t-fix.patch.gz](https://github.com/NixOS/nixpkgs/files/14391742/0001-darwin-10.12-mbstate_t-fix.patch.gz)

(was working on getting rid of libcxxabi so was doing work on llvmPackages_git today).

I removed `sourceRoot` and just did this.
```nix
  prePatch = ''
    chmod u+w -R libcxx
  '';
  
  patches = lib.optionals (stdenv.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinMinVersion "10.13") [
    # https://github.com/llvm/llvm-project/issues/64226
    ./0001-darwin-10.12-mbstate_t-fix.patch
  ];
  
  postPatch = ''
    cd runtimes
  '';
```
