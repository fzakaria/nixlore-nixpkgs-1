From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC >= 9.6 TemplateHaskell doesn't work in pkgsStatic
Date: Sun, 16 Feb 2025 16:09:36 +0000
Message-ID: <275304.c2661502019@nixpkgs.nixlore.dev>
In-Reply-To: <275304@nixpkgs.nixlore.dev>
References: <275304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275304#issuecomment-2661502019
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So does that mean that the `iserv` hadrian package and the `internal-interpreter` flag of e.g. the `ghc` hadrian package are independent of each other?
That would be kind of good since technically we only need the internal interpreter to deal with this regression since nixpkgs doesn't do anything with iserv yet (https://github.com/NixOS/nixpkgs/issues/248979).

I've been able to clear up my question how haskell.nix achieves this since – it just disables the hadrian cross logic altogether.
