From: "TeofilC" <TeofilC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.haskellPackages: fix TemplateHaskell
Date: Wed, 06 Aug 2025 16:52:29 +0000
Message-ID: <383165.c3160887732@nixpkgs.nixlore.dev>
In-Reply-To: <383165@nixpkgs.nixlore.dev>
References: <383165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383165#issuecomment-3160887732
X-GitHub-Login: TeofilC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm no expert in Hadrian but my impression is that there's two related but distinct things going on here. There is the inherent complexity of GHC's build system and there is complexity from Hadrian.

I think when Hadrian was first written, the previous build system had got to a point were the technical debt was too much and a rewrite was needed (this is my impression from reading the Hadrian paper).

Since then, a lot of effort has gone into improving the inherent complexity of GHC's builds. One part of this is ensuring that all of the packages can be built with Cabal.

In my mind, it's not about Hadrian vs Make. It's about reducing the complexity of GHC's build system to the point where it could be implemented in any system (+ Cabal) without too much trouble. And :crossed_fingers: we are there or almost there nowadays. So, hopefully something like what is suggested here is less scary than it sounds.
