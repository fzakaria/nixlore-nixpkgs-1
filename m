From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: addAttrsToDerivation seems broken
Date: Fri, 14 Mar 2025 11:29:44 +0000
Message-ID: <306953.c2724397564@nixpkgs.nixlore.dev>
In-Reply-To: <306953@nixpkgs.nixlore.dev>
References: <306953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306953#issuecomment-2724397564
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It gives the same error as any of the existing adapters that uses `extendMkDerivationArgs` (I am trying `withCFlags` but applies to others as well). 

``error: The ‘env’ attribute set cannot contain any attributes passed to derivation. The following attributes are overlapping: NIX_CFLAGS_COMPILE``

https://github.com/NixOS/nixpkgs/issues/372679 mentions that this works on master but that's not the case for me (using latest nixos-unstable)

Fails with:

``
       nixpkgs.overlays = [
         (self: super: {
           stdenv = super.withCFlags [ "-O3" ] super.stdenv;
         })
       ];
``
