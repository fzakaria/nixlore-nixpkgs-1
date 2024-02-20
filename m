From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freshBootstrapTools: llvmPackages_11 -> llvmPackages_16
Date: Tue, 20 Feb 2024 19:14:17 +0000
Message-ID: <288977.c1954894199@nixpkgs.nixlore.dev>
In-Reply-To: <288977@nixpkgs.nixlore.dev>
References: <288977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288977#issuecomment-1954894199
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for taking a look at this change! however, this is not just a cosmetic change. this is the last client of the LLVM11 toolchain, removing it will allow for dropping LLVM11 from nixpkgs which also moves forward in a step to simplifying the LLVM code as it removes one of the last LLVMs before it switched to a monorepo and unified libcxx / libcxxabi. If you're not aware there are issues with how we are building libcxx / libcxxabi which has resulted to segfaults when libcxx is loaded as well as having to specify libcxxabi when linking. when built together the build system properly re-exports the libcxxabi symbols from libcxx as well as marks the exported from libcxx as non-weak, fixing the segfault issue. (note, i've already committed a work around for the segfaulting libcxx).

- https://github.com/NixOS/nixpkgs/issues/269548 (note that this effects all macos versions when multiple libcxx are loaded) #278945
- https://github.com/NixOS/nixpkgs/issues/166205
