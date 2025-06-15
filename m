From: "TeofilC" <TeofilC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.*: allow opting in to using lld as the linker
Date: Sun, 15 Jun 2025 21:42:46 +0000
Message-ID: <416089.c2974706492@nixpkgs.nixlore.dev>
In-Reply-To: <416089@nixpkgs.nixlore.dev>
References: <416089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416089#issuecomment-2974706492
X-GitHub-Login: TeofilC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This feels like something that's best handled globally, i.e. via a platform configuration that chooses lld as a linker globally for nixpkgs. We're just incurring a lot of complexity in the expression for something that just works when `targetPlatform.linker == "lld"`.

That sounds reasonable! I'll close this for now.

Do you have an example of how to override things to make `lld` the linker globally @sternenseemann? 

> The better direction would probably be to just remove the ld.gold special casing since it's no longer necessary. (Which was a workaround for the mentioned issues and also predates more advanced linker handling in nixpkgs.)

I'll make a new PR with this change
