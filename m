From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Package Bitwarden desktop for macOS
Date: Thu, 11 Apr 2024 22:42:56 +0000
Message-ID: <303417.rc1561827640@nixpkgs.nixlore.dev>
In-Reply-To: <303417.rc1561420603@nixpkgs.nixlore.dev>
References: <303417@nixpkgs.nixlore.dev> <303417.rc1561420603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303417#discussion_r1561827640
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/linux.nix b/pkgs/by-name/bi/bitwarden-desktop/linux.nix
> @@ -0,0 +1,159 @@
> +{ lib, pname, meta, buildNpmPackage, cargo, copyDesktopItems, dbus, electron_28
> +, fetchFromGitHub, glib, gnome, gtk3, jq, libsecret, makeDesktopItem
> +, makeWrapper, moreutils, napi-rs-cli, nodejs_18, patchutils_0_4_2, pkg-config
> +, python3, runCommand, rustc, rustPlatform, ... }:

The first commit should be the absolute minimal to move the file. As-is, it is different enough to *not* trigger Git’s default rename threshold, meaning `git log --follow` etc. will not work, and makes it much more challenging to review because the diff does not understand the move. Further, please do not reformat the file in this way, as it is in the opposite direction of what nixfmt-rfc-style would do.

Why is the `...` needed? It’s invoked by `callPackage`, after all. (I guess it is for the extra stuff, but perhaps a “nested” fn might be better e.g. `{ name, meta }: { buildNpmPackage, … }:` (or maybe the other way around?)
