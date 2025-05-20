From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] vtk: 9.2.6 -> 9.4.2
Date: Tue, 20 May 2025 07:47:25 +0000
Message-ID: <407910.rc2097233745@nixpkgs.nixlore.dev>
In-Reply-To: <407910.rc2097216456@nixpkgs.nixlore.dev>
References: <407910@nixpkgs.nixlore.dev> <407910.rc2097216456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407910#discussion_r2097233745
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vt/vtk/package.nix b/pkgs/by-name/vt/vtk/package.nix

this package.nix is a fully rewrite of generic.nix,  and we can migrate vtk to pkgs/by-name while keep the old vtk_9 packages.
If in the future, a versioned vtk is required, just  add pkgs/by-name/vtk/9.4.nix  and call it.

Also, i dont like the way we call the package.nix with libsForQt5.callPackages, which add extra lines in already large all-packages.nix and makes it hard to override the vtk packages.
