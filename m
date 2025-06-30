From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README.md: discourage overrideAttrs within Nixpkgs
Date: Mon, 30 Jun 2025 18:54:22 +0000
Message-ID: <421201.c3020352217@nixpkgs.nixlore.dev>
In-Reply-To: <421201@nixpkgs.nixlore.dev>
References: <421201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421201#issuecomment-3020352217
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. I've always thought the security-related aspect of this should be addressed by a good security scanner that can descend into more than just attr-accessible derivations.

As far as accidental breakage goes due to a maintainer not realising that their package is being overridden elsewhere, that's what `nixpkgs-review` is supposed to expose, and a package that doesn't expose its breakage at build time doesn't have enough tests.

I think such a broad declaration is in danger of damaging something that I consider to be one of nix's superpowers - the ability to get awkward software with awkward dependencies packaged. Moving all variants of a package to be located with the package also surely means we'll have to expose it as an external attr, which means we'll end up with more `fooBar_20`, `fooBar_noBaz` attrs, which, other than being confusing and weird, may well encourage others to start depending on them. How are users going to know which attrs they're supposed to reference and which ones only exist to satisfy `weirdPackage123`?
