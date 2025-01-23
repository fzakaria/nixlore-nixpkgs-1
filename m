From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make-initrd: use closureInfo again
Date: Thu, 23 Jan 2025 13:29:06 +0000
Message-ID: <372931.rc1926980688@nixpkgs.nixlore.dev>
In-Reply-To: <372931.patch.7cc5a44a61ac@nixpkgs.nixlore.dev>
References: <372931@nixpkgs.nixlore.dev> <372931.patch.7cc5a44a61ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372931#discussion_r1926980688
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/make-initrd.nix b/pkgs/build-support/kernel/make-initrd.nix
> @@ -121,14 +119,7 @@ stdenvNoCC.mkDerivation (
> [...]
> -    # For obtaining the closure of `contents'.
> -    # Note: we don't use closureInfo yet, as that won't build with nix-1.x.
> -    # See #36268.
> -    exportReferencesGraph = lib.zipListsWith (x: i: [
> -      ("closure-${toValidStoreName (baseNameOf x.symlink)}-${toString i}")
> -      x.object
> -    ]) contents (lib.range 0 (lib.length contents - 1));
> -    pathsFromGraph = ./paths-from-graph.pl;

I think you can delete this file now, and remove it from `all-packages` with a throwing alias.
