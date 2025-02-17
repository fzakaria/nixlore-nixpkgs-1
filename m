From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.haskell.compiler.*: unable to install any compiler that is newer than ghc948
Date: Mon, 17 Feb 2025 19:42:03 +0000
Message-ID: <382735.c2663955832@nixpkgs.nixlore.dev>
In-Reply-To: <382735@nixpkgs.nixlore.dev>
References: <382735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382735#issuecomment-2663955832
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, `buildPackages` contains dynamically linked executables. This is governed by `stdenv.buildPlatform` which is dynamic for bootstrapping related concerns. They are used to build everything in the package set proper `pkgsStatic` (or if `pkgsStatic.pkgsHostTarget` if you want to be explicit).
