From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `haskellPackages.time` is null?
Date: Thu, 29 Feb 2024 21:24:44 +0000
Message-ID: <292416.c1971987103@nixpkgs.nixlore.dev>
In-Reply-To: <292416@nixpkgs.nixlore.dev>
References: <292416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292416#issuecomment-1971987103
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is on purpose.

As you can see here https://github.com/NixOS/nixpkgs/blob/5250ee5c0b7086edd435843ae6c3ce537ba44fde/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix#L51

We override all packages bundled with ghc as null. The reason is that those packages are needed to build ghc and are therefore already part of the ghc derivation. They are always available to build with. Thus the nix representation of a haskellPackage does not need them as explicit inputs. The configure step of the build process will automatically discover them.
