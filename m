From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.11-dnspython-2.6.1
Date: Mon, 18 Nov 2024 12:39:16 +0000
Message-ID: <356803.c2482929212@nixpkgs.nixlore.dev>
In-Reply-To: <356803@nixpkgs.nixlore.dev>
References: <356803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356803#issuecomment-2482929212
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly related https://github.com/rthalley/dnspython/issues/1035 and https://github.com/rthalley/dnspython/commit/1b22985f2d67b6dd43259e3c6b853498f1cff712

Could you try to reproduce this issue on current `nixos-unstable` and with a `--rebuild` flag? ( So `nix build github:nixos/nixpkgs/nixos-unstable/#python311Packages.dnspython --rebuild -L`) I suspect some darwin machines (and hydra builders) do not have a problem and created a working, downloadable `dnspython` and the issue is only now apparent, because this specific `dnspython` hasn't been build for the cache
