From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git.libcxxabi: unbreak on x86_64-darwin
Date: Sat, 24 Feb 2024 04:20:31 +0000
Message-ID: <291045.c1962247473@nixpkgs.nixlore.dev>
In-Reply-To: <291045@nixpkgs.nixlore.dev>
References: <291045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291045#issuecomment-1962247473
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this still needs the patch in libcxx

```nix
  patches = lib.optionals (stdenv.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinMinVersion "10.13") [
    # https://github.com/llvm/llvm-project/issues/64226                              
    (fetchpatch {
      name = "0042-mbstate_t-not-defined.patch";                                     
      url = "https://github.com/macports/macports-ports/raw/acd8acb171f1658596ed1cf25da48d5b932e2d19/lang/llvm-17/files/0042-mbstate_t-not-defined.patch";
      relative = "libcxx";
      hash = "sha256-fVbX99W1gQrSaMFeBkzsJmNWNy0xVSw+oFvDe4AYXL0=";
    })
  ];  
    
  patchFlags = [                                                        
    "-p1"                                                               
    "--ignore-whitespace"                                                            
  ];
```

otherwise  other code will not compile. eg:
`duckdb.override { stdenv = llvmPackages_git.libcxxStdenv;  }`

fails without the patch.
