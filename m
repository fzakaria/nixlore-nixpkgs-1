From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "llvmPackages.clangUseLLVM: add --undefined-version by default"
Date: Mon, 02 Sep 2024 21:54:47 +0000
Message-ID: <339036.c2325329385@nixpkgs.nixlore.dev>
In-Reply-To: <339036@nixpkgs.nixlore.dev>
References: <339036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339036#issuecomment-2325329385
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree that it seems better to silence this on a package‐by‐package basis, though I don’t know how large the expected breakage is. Probably most packages don’t have version scripts?

Yeah, I looked for a few minutes and counted 12 critical packages. Though the behavior of enforcing no undefined symbols inside version scripts didn't become default until LLVM 17. I also am not sure as how it affects runtime. Is it purely just metadata? Does it affect dlsym? 

> On a more meta level, you might want to add yourself to the LLVM code owners list?

Agreed, I don't want to be the only code owner. LLVM is a large critical package and the more code owners we have, the better. We already have a good number of maintainers, though we probably could use a few more more active ones which can be more dedicated to LLVM.
