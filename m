From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove python = python3
Date: Fri, 09 May 2025 15:43:43 +0000
Message-ID: <405470.rc2081961302@nixpkgs.nixlore.dev>
In-Reply-To: <405470.rc2081774684@nixpkgs.nixlore.dev>
References: <405470@nixpkgs.nixlore.dev> <405470.rc2081774684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405470#discussion_r2081961302
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix

Some packages like `mnemosyne` do not exist in `python-packages.nix` and thus can be cleaned up cleanly.

For packages like `openbabel` that get two identical `callPackage` calls, it might make sense to just remove the duplicated `callPackage` and reuse the `all-packages.nix` in `python-packages.nix` or the other way round.

I suspect cleaning `toPythonModule` would be impossible though...
