From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sbcl: make deriv options overridable attributes
Date: Thu, 06 Jun 2024 22:17:31 +0000
Message-ID: <317746.c2153492490@nixpkgs.nixlore.dev>
In-Reply-To: <317746@nixpkgs.nixlore.dev>
References: <317746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317746#issuecomment-2153492490
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SO perhaps a reason is to keep overrideAttrs for attrs specific to mkDerivation , and use override for customizations on top of that. But it's hard to find the one true convention in nixpkgs (-:

> Feels like we want the opposite for these values, right? Definitely trigger a rebuild--that's kinda the point. Fundamentally different derivation.

I think it's for cases with `.pkgs` style sets, so as not to cause havoc. In the case if it's referenced inside mkDerivation it will re-build correctly.
