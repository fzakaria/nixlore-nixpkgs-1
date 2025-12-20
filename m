From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages.lldb: use debugserver on Darwin
Date: Sat, 20 Dec 2025 18:46:57 +0000
Message-ID: <374846.c3678029222@nixpkgs.nixlore.dev>
In-Reply-To: <374846@nixpkgs.nixlore.dev>
References: <374846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374846#issuecomment-3678029222
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve lost track of this a bit. I think we’d probably need `lib.licenses.unfree` here, but if CodeLLDB is just copying the binaries out from the source releases without authorization, it’s a bit uncomfortably close to the warez case.

If we can show that this is directly compiled from some FOSS source code, then I suppose the cryptographic signature itself would not be copyrightable, but I’m guessing it’s actually from Apple’s private LLVM fork…

Didn’t we find a way to download the CLT inside a derivation? In that case we could just package it directly, along with `metal` and `ibtool`, as unfree packages direct from the source.
