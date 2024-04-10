From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.aarch64-darwin.stdenv
Date: Wed, 10 Apr 2024 14:32:40 +0000
Message-ID: <273442.c2047720329@nixpkgs.nixlore.dev>
In-Reply-To: <273442@nixpkgs.nixlore.dev>
References: <273442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273442#issuecomment-2047720329
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m currently working on updating cctools and ld64, which should address part of the tooling issue on Linux. These updated packages are building from Apple’s upstream source drop with patches to replace private and platform-specific API usage. After that, I need to work on the SDK update/refactor because it’s likely that x86_64-darwin will need an updated SDK (10.14).

If someone wants to take my draft PR and fix the compiler-rt issue, they’re welcome to do that. My bandwidth is limited, and updating the SDK and tooling is a higher priority for me. There were already packages in the bootstrap needing a newer SDK to build, but cctools and ld64 are the first ones to require it at runtime.

However, before I start working on the SDK stuff, I can take a look at my cross-compilation to see if it’s an easy fix to get it building again. One caveat is it was mentioned in https://github.com/NixOS/nixpkgs/pull/302481 that the LLVM packages are being reworked to build from common derivations, the my cross PR may have to wait on that work to land.
