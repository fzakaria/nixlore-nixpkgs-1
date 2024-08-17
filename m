From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/pkgs: remove `with lib;`, part 2
Date: Sat, 17 Aug 2024 13:29:02 +0000
Message-ID: <335232.rc1720777230@nixpkgs.nixlore.dev>
In-Reply-To: <335232.patch.1f6ce17b6d6e@nixpkgs.nixlore.dev>
References: <335232@nixpkgs.nixlore.dev> <335232.patch.1f6ce17b6d6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335232#discussion_r1720777230
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix

https://github.com/NixOS/nixpkgs/blob/6fe849b249486cb6da455ed5e0675b5e433efd08/nixos/modules/misc/documentation.nix#L102-L103

This change causes a rebuild because `lazy-options.json` uses `pkgs.path` and thereby takes a reference on `pkgs/pkgs-lib` and `nixos` -- so any changes in those directories will cause a rebuild.

The actual output is identical.
