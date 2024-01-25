From: "elliottslaughter" <elliottslaughter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: drop LLVM11
Date: Thu, 25 Jan 2024 00:21:26 +0000
Message-ID: <283591.c1909140885@nixpkgs.nixlore.dev>
In-Reply-To: <283591@nixpkgs.nixlore.dev>
References: <283591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283591#issuecomment-1909140885
X-GitHub-Login: elliottslaughter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@a-n-n-a-l-e-e let me know if I should move this discussion to a different thread; until then I'll just reply here.

That looks like a missing dependency. In general, Terra only relies on a minimal LLVM build. (For our builds, I usually turn off all the optional build flags.) It's fine if you built LLVM with optional dependencies but then that means you'll have to add those dependencies to Terra.

I'm not an expert on what this `FFI` is but I've noticed that in many distros, the set of default LLVM dependencies has been creeping up over time (even though LLVM actually does not require them to be enabled). I would consult the LLVM build itself to determine what this `FFI` is and then add it to Terra, and see if that fixes it.

I see I forgot to release the current support for LLVM 17 in Terra, which I'll probably do shortly. Until then, version 1.1.1 supports up to LLVM 16.
