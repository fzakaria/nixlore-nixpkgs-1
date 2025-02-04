From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler: unify logic determining whether NCG is available
Date: Tue, 04 Feb 2025 21:08:33 +0000
Message-ID: <379365.c2635080627@nixpkgs.nixlore.dev>
In-Reply-To: <379365@nixpkgs.nixlore.dev>
References: <379365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379365#issuecomment-2635080627
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume there are more of these re-usable bits. Do we want a file for each or something like ` useLLVM ? !((import ./common-utils.nix).have-ncg { inherit lib stdenv version; }),`

Possibly yes, but I wouldn't want to commit to a design right now. There are multiple approaches we could take for further unifying these expressions. This one could also turn out to be special in a way, since it is one of the few things shared between the source built and binary GHCs.
