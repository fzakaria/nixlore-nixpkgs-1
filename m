From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkDerivation stdenv regression: folder named `doc` removes itself from $out. Breaking change or unintenionally?
Date: Thu, 01 Aug 2024 08:10:17 +0000
Message-ID: <331472.c2262320567@nixpkgs.nixlore.dev>
In-Reply-To: <331472@nixpkgs.nixlore.dev>
References: <331472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331472#issuecomment-2262320567
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems it was triggered before. I experience this (not a bug), because nixpkgs now exports the nixpkgs-manual as a package.

 nixpkgs-manual = callPackage ../../doc/doc-support/package.nix { };
  
I preproces the nixpkgs source in a derivation, before evaluating it.

The workaround doesn't work
`forceShare = [ ];`

using
 `dontFixup = true`


Closing this issue.  Since it is intentional behavior.
