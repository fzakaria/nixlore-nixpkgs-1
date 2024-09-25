From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Legacy LLVM Version Removal
Date: Wed, 25 Sep 2024 23:46:46 +0000
Message-ID: <305146.c2375459000@nixpkgs.nixlore.dev>
In-Reply-To: <305146@nixpkgs.nixlore.dev>
References: <305146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305146#issuecomment-2375459000
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you clarify to me what the problem is with LLVM 12? I assume the common expression reduces the amount of work it takes to maintain it. In what way does LLVM 12 cause extra work? Build time on Hydra for LLVM is not that bad in my experience (in fact the intermediate GHC versions like 9.4.5 we have and need to find a way to get rid of are much worse) and given that just GHC depends on it, I'm completely okay if less scrutiny is applied when testing changes w.r.t. LLVM 12.

> GHC 9.4.5 could theoretically be bumped to LLVM 13

GHC 9.4.* officially supports up to LLVM 14. All GHC versions earlier than that already use the maximum officially supported LLVM version (12).
