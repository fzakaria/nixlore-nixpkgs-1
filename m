From: "ljmf00" <ljmf00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dmd
Date: Sun, 27 Oct 2024 22:40:40 +0000
Message-ID: <350898.c2440201793@nixpkgs.nixlore.dev>
In-Reply-To: <350898@nixpkgs.nixlore.dev>
References: <350898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350898#issuecomment-2440201793
X-GitHub-Login: ljmf00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

DMD and LLVM compiler contributor here. I started using nixos recently and also felt into this error. I recently added D demangling into LLVM. Idk if this is relying on the LLVM to do linking step, but nevertheless the error seems correct to me, although, not covered by DMD testsuite correctly (its expected to fail, but not demangled).

I think the PR you made is ok as a workaround but we need to fix this at upstream by instructing the linker in the testsuite mode to not demangle the symbols. CC @dkorpel @RazvanN7 can one of you take a look at this? :)
