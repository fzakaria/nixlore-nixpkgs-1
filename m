From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustic: rename from rustic-rs
Date: Sat, 03 Aug 2024 09:27:38 +0000
Message-ID: <331757.c2266652632@nixpkgs.nixlore.dev>
In-Reply-To: <331757@nixpkgs.nixlore.dev>
References: <331757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331757#issuecomment-2266652632
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Renaming the package and moving it to the `by-name` hierarchy.

It's not allowed (per CI) to rename a package _without_ moving to the by-name hierarchy, so I'm not sure I agree that these are two different things.

> I am also not sure whether the all-packages.nix change is actually correct, as by-name packages are imported automatically!

Yes, but this package needs an argument passed to it, so it has to still be listed in all-packages.nix.  This is what the by-name documentation [says to do](https://github.com/NixOS/nixpkgs/tree/523e0c0310a8e92500818632603fe118fb8b2acd/pkgs/by-name#changing-implicit-attribute-defaults), and also what the countless examples of by-name packages that take callPackage overrides already in Nixpkgs do.
