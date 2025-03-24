From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: move to pkgs/by-name, combine full and minimal definitions
Date: Mon, 24 Mar 2025 03:01:52 +0000
Message-ID: <392518.c2746760940@nixpkgs.nixlore.dev>
In-Reply-To: <392518@nixpkgs.nixlore.dev>
References: <392518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392518#issuecomment-2746760940
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this a revocation of #375992? Actually, I made that because then I intended to integrate the Racket package system into Nixpkgs and bootstrap Racket from BC(minimal) to CS(minimal) to CS(full) instead of utilizing the bytecode built in the released source archives (see #373716). The separation was made so that I could focus on the minimal distribution. This plan was stuck due to obscure build failures and I have had no time to try to settle them, even until now. But I don't think it should be considered to be failed already, and someday I may pick it up.

~If the classification is really important according to the upstream, IMO you should better move the recipes to `pkgs/development/compilers/racket`, instead of fitting them into the flattened `by-name` structure, which is more suitable for one-version-only packages. After all,~
~> Even though we're in pkgs/by-name, we have to still use all-packages.nix to supply the correct stdenv and the boolean.~
