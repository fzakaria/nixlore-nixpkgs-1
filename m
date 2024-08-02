From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ipu6: Don't build out-of-tree driver for kernels that have it
Date: Fri, 02 Aug 2024 12:32:12 +0000
Message-ID: <331747.c2265258291@nixpkgs.nixlore.dev>
In-Reply-To: <331747@nixpkgs.nixlore.dev>
References: <331747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331747#issuecomment-2265258291
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we want to remove them from the attrset alltogether too?

I can still try to build `linuxPackages_latest.ipu6-drivers`, and it throws a lot of build errors. Should probably only be available for kernels that don't have it in-tree.

`pkgs/top-level/linux-kernels.nix` seems to have a bunch of `if lib.versionOlder kernel.version "x.y" then callPackage ../os-specific/linux/something { } else null;`.
