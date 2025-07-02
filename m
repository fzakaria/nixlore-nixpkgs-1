From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: guide for using `let in` vs `rec` vs `finalAttrs`
Date: Wed, 02 Jul 2025 19:03:25 +0000
Message-ID: <315337.c3029022788@nixpkgs.nixlore.dev>
In-Reply-To: <315337@nixpkgs.nixlore.dev>
References: <315337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-3029022788
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > one drive-by contribution away from being migrated to `finalAttrs`, we should write even `rec` based derivations as if they automatically respond to overrides.

> Don't people already do that?

I don't really like the word "migrate" which seems one is superior than another deprecated one, while they have different semantics and are not actually interchangeable in their own scopes.

Sorry for duplicating about detail reasons below. I didn't read the first comment correctly at the first glance.
`rec` and `let` are variable substitution to only decrease (Nix) program complexity. `finalAttrs` is for responsive variables that should change on `override`. We should not use `finalAttrs` for any "duplicated literal" that are NOT responsive. Otherwise overriding them will make the the derivation semantically incorrect, thus prevent people from building them successfully after override. See #310373

An obvious example is `github:awesomeprogram/awesomeprogram` should not be changed to `github:patched/patched` or `github:awesomeprogram/patched` when overriding its name. This does not improve anything but adds a footgun and worsen eval time.
