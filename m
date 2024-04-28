From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: style guide for use of `with`
Date: Sun, 28 Apr 2024 11:10:33 +0000
Message-ID: <292468.c2081437395@nixpkgs.nixlore.dev>
In-Reply-To: <292468@nixpkgs.nixlore.dev>
References: <292468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292468#issuecomment-2081437395
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've finally found a good example: `version` can come from both `lib` and the derivation itself.

Yes, `with` can easily shadow other implicit bindings (as from `rec` etc.)
I think it's still fine (and quite ergonomic) to use `with`... outside of *implicitly recursive* attrsets, which have other issues anyways when it comes to derivations, like overrides not behaving as one could hope.

From that point of view, wouldn't it make more sense to deprecate the `mkDerivation rec { ... }` antipattern instead?
