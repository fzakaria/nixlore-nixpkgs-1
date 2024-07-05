From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{12,13,14,15,16,17,18,git}.llvm: use libcxx under llvm platform
Date: Fri, 05 Jul 2024 18:07:03 +0000
Message-ID: <324489.c2211238790@nixpkgs.nixlore.dev>
In-Reply-To: <324489@nixpkgs.nixlore.dev>
References: <324489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324489#issuecomment-2211238790
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> rustc seems to use `pkgsBuildBuild.llvmPackages_18.libllvm` which under pkgsLLVM is still linked to libstdc++.

That's not what's broken. Build rustc in pkgsLLVM and keep the failed derivation, ldtree the rustc driver shared library and you'll see two C++ runtimes.
