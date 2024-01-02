From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emscripten: 3.1.47 -> 3.1.50
Date: Tue, 02 Jan 2024 11:57:27 +0000
Message-ID: <269904.c1873937282@nixpkgs.nixlore.dev>
In-Reply-To: <269904@nixpkgs.nixlore.dev>
References: <269904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269904#issuecomment-1873937282
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many apologies for all this. The mention of atomic operations reminds me of https://github.com/NixOS/nixpkgs/pull/223282, which makes my hunch that this is about the bump to LLVM 17, which the crash also says is unsupported. Emscripten runs on tip of tree LLVM. 

If this is agreeable, in a few hours I can add a derivation back for 3.1.47 so GHC can keep depending on that. I’m not sure how else to fix the other caching issue in emscripten. It seems like the various libs just don’t build in all the variants any more, and I assumed the caching was just to speed things up for downstream derivations.
