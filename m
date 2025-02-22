From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclPackages.frink: init at 2.2.2p4
Date: Sat, 22 Feb 2025 16:11:48 +0000
Message-ID: <384219.rc1966547180@nixpkgs.nixlore.dev>
In-Reply-To: <384219@nixpkgs.nixlore.dev>
References: <384219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384219#discussion_r1966547180
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tcl-modules/by-name/fr/frink/package.nix b/pkgs/development/tcl-modules/by-name/fr/frink/package.nix

This is not a tcl module (you can't `package require` it from tclsh), so it should go at top level. Unfortunately there is already another top-level package with the same name.

To bring us in line with other distros and repology[^1][^2], I propose we rename rename the current `frink` to `frink-lang`, name the package from this PR `frink-tcl`, and finally after the name deprecation period is over we rename `frink-tcl` to `frink`. @fehrenbach (maintainer of the current `frink` package) what do you think about this?

[^1]: https://repology.org/project/frink/packages
[^2]: https://repology.org/project/frink-lang/packages
