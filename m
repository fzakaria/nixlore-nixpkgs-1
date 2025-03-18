From: "cherrypiejam" <cherrypiejam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Tue, 18 Mar 2025 23:14:09 +0000
Message-ID: <369283.c2734932587@nixpkgs.nixlore.dev>
In-Reply-To: <369283@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#issuecomment-2734932587
X-GitHub-Login: cherrypiejam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was trying to build `nix-build -A typstPackages --keep-going` and I get a hash mismatch on every single derivation. This is the case on both Darwin and NixOS. I tried with both Nix 2.3 and Nix 2.26.3 (`nixVersions.minimum` and `nixVersions.nix_2_26`).
> 
> I want to merge this, but ... I need to see it build! 🙂

I just updated the meta data of Typst packages. This is the annoying part as Typst Universe API doesn't provide a way to fetch a package with a specific hash, so once in a while (idk how frequent, maybe in a few days) all packages have a different hash (including ones with older versions). This is some features perhaps can be requested to the Typst Universe.

EDIT: I patched the maintenance script to always have a fixed order of dependencies to make sure the same file are generated in the absence of no hash changes.
