From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima-bin: Fix completion generation
Date: Tue, 20 Aug 2024 09:54:21 +0000
Message-ID: <331782.c2298455088@nixpkgs.nixlore.dev>
In-Reply-To: <331782@nixpkgs.nixlore.dev>
References: <331782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331782#issuecomment-2298455088
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @tricktron I don't like the idea of pulling in the compiler just to patch the binary. It seems like you're reimplementing what autopatchelf already [does](https://github.com/NixOS/nixpkgs/blob/4ab23fb6fc62dc78a4896cc9366d5b11067957ce/pkgs/build-support/setup-hooks/auto-patchelf.py#L410-L411), but using NIX_CC. I don't see the benefit of it compared to my [original version](https://github.com/NixOS/nixpkgs/commit/916c118e9bb7829b6d663bd3155ca30fd5eae39e).
> 
> I've modified it to add a postFixup hook to run after everything is patched. It seems cleaner than overriding fixupPhase entirely and less intrusive than pulling in the compiler or manually patching the binary.

@YorikSar I did not know about the `postFixupHooks` function. I completely agree, this looks much cleaner. Great job :+1:.
