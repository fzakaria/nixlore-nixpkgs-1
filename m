From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: finalAttrs.doCheck -> finalAttrs.finalPackage.doCheck
Date: Fri, 01 Dec 2023 00:47:36 +0000
Message-ID: <271241.c1835171327@nixpkgs.nixlore.dev>
In-Reply-To: <271241@nixpkgs.nixlore.dev>
References: <271241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271241#issuecomment-1835171327
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, I forgot that `mkDerivation` applies some logic between `doCheck` coming in and `doCheck` going out.
Makes sense. It's unfortunate that we don't have a more direct way to access that outgoing `doCheck`, but I don't see a good enough alternative that doesn't massively rewrite `make-derivation.nix`, other than yours!
