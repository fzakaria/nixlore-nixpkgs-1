From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: generic: if `$NIX_BUILD_SHELL` is not bash, setup failed by shopt
Date: Tue, 30 Sep 2025 21:36:18 +0000
Message-ID: <415487.c3353885014@nixpkgs.nixlore.dev>
In-Reply-To: <415487@nixpkgs.nixlore.dev>
References: <415487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415487#issuecomment-3353885014
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just opened #447600, which should cause the existing error to trip

This:

https://github.com/PowerUser64/nixpkgs/blob/b379800680d4eec8e61785c69ba04d2e7d1075ef/pkgs/stdenv/generic/setup.sh#L7-L11

... becomes this:

https://github.com/PowerUser64/nixpkgs/blob/1db1390cd5e710862056b5afaea094d96c790d9c/pkgs/stdenv/generic/setup.sh#L7-L11

(adding a check for the `shopt` command, which is a bash-specific builtin)
