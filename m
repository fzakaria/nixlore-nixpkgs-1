From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPgrxExtension: avoid empty RUSTFLAGS
Date: Mon, 12 Aug 2024 11:13:23 +0000
Message-ID: <333982.c2283687821@nixpkgs.nixlore.dev>
In-Reply-To: <333982@nixpkgs.nixlore.dev>
References: <333982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333982#issuecomment-2283687821
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada

> You could do a RUSTFLAGS="$RUSTFLAGS...."

Doesn't this have the same problem?

If `RUSTFLAGS` is empty, `RUSTFLAGS="$RUSTFLAGS -Clink-args=-Wl,-undefined,dynamic_lookup"` will start with a space and break `cargo-pgrx`.

Edit: `RUSTFLAGS="${RUSTFLAGS:+${RUSTFLAGS} }-Clink-args=-Wl,-undefined,dynamic_lookup"` works I think. I'll change the PR.
