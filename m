From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emscripten: 3.1.55 -> 3.1.64
Date: Fri, 12 Jul 2024 19:45:09 +0000
Message-ID: <326633.c2226250354@nixpkgs.nixlore.dev>
In-Reply-To: <326633@nixpkgs.nixlore.dev>
References: <326633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326633#issuecomment-2226250354
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossComputerGuy as noted in https://github.com/emscripten-core/emscripten/issues/11362, emscripten upstream's policy is to always build LLVM from tip of tree at the time of release. Historically, I think given how funky LLVM has been to build and how hard to keep up to date, the last few years at least we've just backported whatever we needed to latest LLVM stable -- in many cases, many of the back ported patches in LLVM are the fault of keeping emscripten up to date.

On the one hand, it seems like pinning emscripten to use llvmPackages_git could be an option if you think that that's going to actually be able to stay on track now that all this reworking has been done, but I suppose it'll still be a little misaligned from emscripten's idea of having a specific git commit per release (ie llvmPackages_git will actually jump ahead of the version of LLVM emscripten says we should be using). For now I'm okay with just continuing to backport stuff as needed to LLVM stable, rather than adding yet another derivation of an emscripten-specific LLVM, if that works for you!

@RaitoBezarius
