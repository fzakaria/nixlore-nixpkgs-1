From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17.{clang,tblgen}: fix builds on aarch64
Date: Wed, 12 Feb 2025 16:02:45 +0000
Message-ID: <381163.c2654160391@nixpkgs.nixlore.dev>
In-Reply-To: <381163@nixpkgs.nixlore.dev>
References: <381163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381163#issuecomment-2654160391
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there are not many packages which require llvm-17 on aarch64 linux (according to https://malob.github.io/nix-review-tools-reports/nixpkgs:trunk/nixpkgs_trunk_1811789.html) outside of the llvm-17 package set:
- clipbuzz.aarch64-linux
- haskellPackages.llvm-codegen.aarch64-linux
- ly.aarch64-linux
- mepo.aarch64-linux
- mlir_17.aarch64-linux
- rivercarro.aarch64-linux
- zig_0_12.aarch64-linux

and rather use some patch in an unmerged PR which seems non-trivial to verify if it has any unintended side-effects just marking llvm-17 broken on aarch64-linux seems like a better option to me.
