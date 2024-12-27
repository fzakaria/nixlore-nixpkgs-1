From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Fri, 27 Dec 2024 15:03:14 +0000
Message-ID: <365057.c2563781737@nixpkgs.nixlore.dev>
In-Reply-To: <365057@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#issuecomment-2563781737
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Toolchain is covering more than just the cc, linker, and bintools. It's guarding previous checks for `useLLVM` as `toolchain == "llvm"`. So it doesn't just specify what options are in use but as a simple definition for what toolchain we have in use.

That’s precisely the problem: we split things up, but don’t condition on the split things, so we still essentially have one monolithic coupled toolchain selector with the illusion of more specificity. “What toolchain? LLVM” is not an answer that makes sense if you can vary other components of the toolchain freely, and indeed this causes problems in practice now for Darwin. The only way to split it up that makes sense is to cover every bit of relevant variance as separate fields and ensure that all downstream packages look at those.
