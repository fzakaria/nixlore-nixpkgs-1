From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{12,13,14,15,16,17,18,git}.llvm: use libcxx under llvm platform
Date: Fri, 05 Jul 2024 20:40:20 +0000
Message-ID: <324489.c2211389814@nixpkgs.nixlore.dev>
In-Reply-To: <324489@nixpkgs.nixlore.dev>
References: <324489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324489#issuecomment-2211389814
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well there is this suspicious comment:

https://github.com/NixOS/nixpkgs/blob/23d4f834536bbc48503051d3dcd1984bcc67f734/pkgs/development/compilers/rust/1_78.nix#L29-L30

llvm_18 is also being passed from above as an argument:

https://github.com/NixOS/nixpkgs/blob/35d2ffe69d827b216c2a90007528d96881979347/pkgs/top-level/all-packages.nix#L16408-L16415

And there is this, which is suspicious:
```
nix eval --raw .#pkgsLLVM.rustc.unwrapped.NIX_LDFLAGS
--push-state --as-needed -lstdc++ --pop-state
```
