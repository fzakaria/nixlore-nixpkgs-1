From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oama: init at 0.14
Date: Tue, 20 Aug 2024 05:11:16 +0000
Message-ID: <335989.rc1722695115@nixpkgs.nixlore.dev>
In-Reply-To: <335989@nixpkgs.nixlore.dev>
References: <335989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335989#discussion_r1722695115
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/oama/default.nix b/pkgs/tools/networking/oama/default.nix

A couple things here:

1. Is there anyway to get upstream to release this to Hackage?  Updating Haskell packages in Nixpkgs (and other Linux distros) happens all automatically for packages that are released to Hackage, but not for packages that are just in GitHub.
2. If the upstream author is not interested in releasing to Hackage, I find it generally nicer to split the `cabal2nix` output from the hand-edited portion of the derivation, and include an update script.  Take a look at `pkgs/development/tools/haskell/dconf2nix/` or `pkgs/development/tools/purescript/spago/` for examples of this.  This should also help you get rid of the manual overrides in `pkgs/top-level/all-packages.nix`.
