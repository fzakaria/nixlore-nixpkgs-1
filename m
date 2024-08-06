From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: support structuredAttrs in setup hooks
Date: Tue, 06 Aug 2024 22:18:19 +0000
Message-ID: <318614.r2222218558@nixpkgs.nixlore.dev>
In-Reply-To: <318614@nixpkgs.nixlore.dev>
References: <318614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318614#pullrequestreview-2222218558
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with `nix-build --expr 'with import ./. { }; let p1 = import pkgs/test/release/default.nix { }; p2 = import lib/tests/release.nix { }; in lib.filter lib.isDerivation (builtins.attrValues (p1 // p2 // tests.stdenv // tests.stdenv-inputs))'`

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
