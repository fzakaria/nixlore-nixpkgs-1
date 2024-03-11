From: "chenlijun99" <chenlijun99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages.clang unable to find headers of compiler-rt
Date: Mon, 11 Mar 2024 09:55:20 +0000
Message-ID: <294281.c1988018117@nixpkgs.nixlore.dev>
In-Reply-To: <294281@nixpkgs.nixlore.dev>
References: <294281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294281#issuecomment-1988018117
X-GitHub-Login: chenlijun99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tests.cc-wrapper.llvmTests.llvmPackages.clang` builds for my nixpkgs version. In fact, `nix build nixpkgs#tests.cc-wrapper.llvmTests.llvmPackages.clang` works fine.

Also, running `nix develop nixpkgs#tests.cc-wrapper.llvmTests.llvmPackages.clang` and inside the shell I can compile `sanitizers.c` (as well as the simple program in my bug report) without the `-fsanitize=...` flags. `clang sanitizers.c` works fine.

OTOH the `clang` that I obtain using `nix shell nixpkgs#llvmPackages.clang` can't compile `sanitizers.c` even with the flags used in the test: `-fsanitize=address,undefined`.
