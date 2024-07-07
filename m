From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-language-server: GHC ABIs don't match!
Date: Sun, 07 Jul 2024 09:17:07 +0000
Message-ID: <321569.c2212382173@nixpkgs.nixlore.dev>
In-Reply-To: <321569@nixpkgs.nixlore.dev>
References: <321569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321569#issuecomment-2212382173
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, as step 1 I can offer a workaround:
The second version of Cabal and Cabal-syntax (which does, but should not fail this check) is introduced by cabal-install. Since you most likely only want to use cabal-install and not develop against it you can dodge this problem by not installing cabal-install (and stack) as dependencies of your Haskell package but just install `pkgs.cabal-install` additionally as a system package (e.g. the buildInputs of a shell.nix). Then the binary will be available without polluting your Haskell package set.
