From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.consult-gh: 1.0-unstable-2024-08-11 -> 20240824.2055 (Use from MELPA)
Date: Wed, 28 Aug 2024 11:18:33 +0000
Message-ID: <337635.rc1734491064@nixpkgs.nixlore.dev>
In-Reply-To: <337635.rc1732195226@nixpkgs.nixlore.dev>
References: <337635@nixpkgs.nixlore.dev> <337635.rc1732195226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337635#discussion_r1734491064
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
> @@ -15,10 +15,6 @@ lib.packagesFromDirectoryRecursive {
>      inherit (pkgs) codeium;
>    };
>  
> -  consult-gh = callPackage ./manual-packages/consult-gh {

> In the future, to reduce breaking changes like this, should we suggest doing similar package separation for new manual packages? 

I think it is reasonable.
For all the intents and purposes, MELPA is defining what is a package, and asserting that a same source tree can generate various packages.
This is not an alien concept for us in Nixpkgs - e.g. `haskell-packages.Agda` provides two packages, Agda itself and agda2-mode.

The drawback is that it will require more caution and diligence from the package maintainer.
But I think it is part of the job.
