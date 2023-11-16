From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nix-env_--upgrade_replaces_a_package_being_upgraded_with_a_?= =?utf-8?q?different_one_instead_of_updating_it_(octave-8.3.0_=E2=86=92_oc?= =?utf-8?q?tave-8.3.0-zeromq-1.5.5)?=
Date: Thu, 16 Nov 2023 21:10:01 +0000
Message-ID: <267960.c1815319839@nixpkgs.nixlore.dev>
In-Reply-To: <267960@nixpkgs.nixlore.dev>
References: <267960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267960#issuecomment-1815319839
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a limitation of how `nix-env` handles package and versions: It only knows about the derivation name, which it has to parse to find the name and the version,as implemented and explained here:

https://github.com/NixOS/nix/blob/7ba4e073e8622ca86b52e03d68476e80250ab62f/src/libstore/names.cc#L22-L38

The syntax makes it so that `octave-8.3.0-zeromq-1.5.5` is effectively `{ name = octave; version = 8.3.0-zeromq-1.5.5; }`. It's obviously not optimal, but there's not much that can be done in Nix proper (if only because of backwards-compat). The only way to avoid that is to fix the name of `octave-8.3.0-zeromq-1.5.5` in Nixpkgs to follow the specification that Nix expects.

I'm moving this to Nixpkgs as it's the place where it can be fixed.
