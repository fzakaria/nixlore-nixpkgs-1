From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some setup hooks attempt to add phases to nonexistent `postHooks` array
Date: Sun, 15 Sep 2024 02:53:18 +0000
Message-ID: <341930.c2351322551@nixpkgs.nixlore.dev>
In-Reply-To: <341930@nixpkgs.nixlore.dev>
References: <341930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341930#issuecomment-2351322551
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my PR:

>@mrshmllow noted to me that stdenv's runHook description seems to imply that it look for <name>Hook and <name>Hooks, which would perfectly explain the uses of `postHook{,s}` everywhere. I believe this should definitely documented because this is a really confusing thing.

>see: https://github.com/NixOS/nixpkgs/blob/d046abc67736e6f5bc86f796f9fdb4a40a98bf68/pkgs/stdenv/generic/setup.sh#L165

This would explain why `postHook` and `postHooks` works fine, and why one is completely undocumented while the other is at least findable in stdenv, its due to the runHook semantics. This should definitely be documented and imho all references of postHooks should be replaced to postHook. This behaviour is confusing and unintuitive.
