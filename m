From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: remove `multiArch=false` and wrong usage of `extraPkgs`
Date: Wed, 24 Apr 2024 21:33:34 +0000
Message-ID: <279260.c2075886593@nixpkgs.nixlore.dev>
In-Reply-To: <279260@nixpkgs.nixlore.dev>
References: <279260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279260#issuecomment-2075886593
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

35 packages that either do `extraPkgs = pkgs: appimageTools.defaultFhsEnvArgs.multiPkgs pkgs;` or accidentally use the top-level input.
With the latter I mean:
```nix
{ appimageTools, pandoc }:
appimageTools.wrapType2 {
  # Haa, the joys of being bamboozled by the `with;` keyword!
  # I can say that I've had experience with that, I'm definitively not still angry about the time I wasted for #248898.
  extraPkgs = pkgs: with pkgs; [ pandoc ];
}
```
*Maybe* fixing this should be a separate PR.
