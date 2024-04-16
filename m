From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] justStaticExecutables: Forbid references to GHC
Date: Tue, 16 Apr 2024 12:12:59 +0000
Message-ID: <304352.r2003453723@nixpkgs.nixlore.dev>
In-Reply-To: <304352@nixpkgs.nixlore.dev>
References: <304352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304352#pullrequestreview-2003453723
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`disallowedRequisites` needs to become an argument to `haskellPackages.mkDerivation` and transparently passed on to `stdenv.mkDerivation` in there. Otherwise `disallowedRequisites` will only be set depending on override order, i.e. any `overrideCabal`-based function applied after `justStaticExecutables` would revert the change again, as it uses a different fix point from `overrideAttrs`.
