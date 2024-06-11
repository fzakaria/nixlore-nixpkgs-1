From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.haskellPackages; changing a packages revision doens't update its pkg-db id
Date: Tue, 11 Jun 2024 17:19:57 +0000
Message-ID: <318837.c2161260349@nixpkgs.nixlore.dev>
In-Reply-To: <318837@nixpkgs.nixlore.dev>
References: <318837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318837#issuecomment-2161260349
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m not entirely sure I can follow your arguments, according to what I know cabal decides whether it needs to rebuild based on the package ids in the package db. The package db of globally installed packages is normally just a name without anything, however, in case of the nixpkgs package db it’s a name + suffix, the question is, who picks this suffix and based on what criteria. I say it should be dependent on the hash of the entire package, that way, we could be sure cabal realises it has to rebuild if nix has been rebuilding the package db
