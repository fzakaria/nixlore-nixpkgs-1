From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gn: install gn-mode.el as well
Date: Mon, 19 Aug 2024 14:33:23 +0000
Message-ID: <333261.c2296730393@nixpkgs.nixlore.dev>
In-Reply-To: <333261@nixpkgs.nixlore.dev>
References: <333261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333261#issuecomment-2296730393
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It complicates the things a bit, because in Nixpkgs we provide byte-compiled and native-compiled outputs (via our Elisp framework).
Merely throwing the raw Elisp files into the Nix Store is not sufficient.

(Yes, this should be ruled as a bug in Cmake too.)

----------

Further, I think it is a bit inefficient, because we do not need to build the whole `gn` (and cause a mass rebuild) in order to pick the Emacs mode.
It is way cleaner to write a `melpaBuild` expression for it.
