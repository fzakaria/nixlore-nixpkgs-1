From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libe-book: fix cross-compilation
Date: Mon, 23 Jun 2025 23:21:24 +0000
Message-ID: <419393.c2998260792@nixpkgs.nixlore.dev>
In-Reply-To: <419393@nixpkgs.nixlore.dev>
References: <419393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419393#issuecomment-2998260792
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `nix-build -A pkgsCross.aarch64-multiplatform.libe-book`
> 
> Don't tell me all this time I could have just used this short command instead of `-I` and `-E` 💀

Haha, maybe, I'm not sure if there are subtle differences to what you did.
 
> > Maybe consider adding `strictDeps = true;` to prevent regressions.
> 
> Am I tripping or is there nothing about this attribute in the [Nixpkgs Manual](https://nixos.org/manual/nixpkgs/stable/)? Where can I read more about this attribute?

Hm, yeah, it seems to be one of those things. I guess https://github.com/NixOS/nixpkgs/issues/178468 is something you could check out?

In broad strokes and as far as I understand it, `buildInputs` and `nativeBuildInputs` are used together for native compilation and only used separately for cross-compilation. Until and unless [`strictDepsByDefault`](https://nixos.org/manual/nixpkgs/unstable/#opt-strictDepsByDefault) is enabled, setting `strictDeps = true;` for an individual derivation makes sure that native compilation also treats `buildInputs` and `nativeBuildInputs` separately for that derivation.

So, if you put `strictDeps = true;` in the current `libe-book` derivation, without your fix, you can observe that even `nix-build -A libe-book` will fail and in that way it will help prevent future issues since a build failure is more easily detected.
