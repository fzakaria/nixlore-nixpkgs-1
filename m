From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix build by fully vendoring old cryptography version nix files.
Date: Wed, 14 Aug 2024 01:38:57 +0000
Message-ID: <334286.c2287668225@nixpkgs.nixlore.dev>
In-Reply-To: <334286@nixpkgs.nixlore.dev>
References: <334286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334286#issuecomment-2287668225
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would you be comfortable with vendoring the Python libraries under the Ceph directory and importing them in a `let` rather than an exposed

@emilazy It's possible but wouldn't be my favourite -- in fact when I made this change I thought I should already have done the top-level package earlier:

Outherwise one can't `nix-build -A cryptography_40` to build/test it quickly, not use overlays to implement workarounds in downstream usage, and so on.

I already put a big comment, inside the file itself, and now added another comment in `all-packages.nix`. We could also put `_old_` in the name if that'd be useful (though I'd already be surprised if somebody used it "accidentally", given that all of nixpkgs except ceph has already moved on to the newer version).
