From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: use zero for trivialautovarinit
Date: Sat, 29 Mar 2025 12:04:45 +0000
Message-ID: <393344.c2763330031@nixpkgs.nixlore.dev>
In-Reply-To: <393344@nixpkgs.nixlore.dev>
References: <393344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393344#issuecomment-2763330031
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> We could add `-enable-trivial-auto-var-init-zero-knowing-it-will-be-removed-from-clang` for LLVM versions before 16, which would enable consistent behaviour between all versions. Would that be an appropriate solution in your opinion?

*I* wouldn't be fundamentally against it if it works. Though note cc-wrapper's `add-hardening.sh` doesn't inherently know about compiler versions, it would require adding another explicit flag a la `@isClang@` to switch whether this flag is needed. We're also trying to push logic involving specific knowledge about e.g. compiler versions out of `cc-wrapper` (see things like `hardeningUnsupportedFlagsByTargetPlatform`) so potentially it could become a flag on the compiler's `passthru`? The other, slightly lazier option this suggests would be simply re-marking older clang versions as _not_ supporting `trivialautovarinit` at all.

> No, I don’t. My statement about better suitability was based on the slightly better performance of `=zero` vs. `=pattern`.

I hadn't seen this - do you have a link for me?

I was assuming by "suitable for production" you meant that it is less likely to cause a ("safe") crash when an uninitialized variable is used, a crash which is great for discovering you have a problem but it merely downgrades a potential RCE into a DoS (though admittedly that's all **any** of the other hardening flags do).
