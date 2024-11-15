From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.clang: move add-nostdlibinc-flag.patch to cc-wrapper
Date: Fri, 15 Nov 2024 12:34:23 +0000
Message-ID: <356162.c2478717289@nixpkgs.nixlore.dev>
In-Reply-To: <356162@nixpkgs.nixlore.dev>
References: <356162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356162#issuecomment-2478717289
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that apparently the `libc++` test case used to justify the LLVM patch previously now works without passing the flag at all (per discussion on Matrix), It would be good to verify if we actually need this. e.g., if we’re not passing it to GCC, is GCC currently leaky in the same way Clang would be without this flag? If so, then I don’t think it’s worth it to bother passing it at all, given the pitfalls.

cc @NixOS/llvm @NixOS/stdenv
