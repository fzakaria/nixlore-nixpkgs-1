From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-generate: 0.21.1 -> 0.21.3
Date: Sat, 10 Aug 2024 10:42:38 +0000
Message-ID: <333488.c2280943356@nixpkgs.nixlore.dev>
In-Reply-To: <333488@nixpkgs.nixlore.dev>
References: <333488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333488#issuecomment-2280943356
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem seems to be with version of libgit2.

pkg-configs is looking for:
```
libgit2 libgit2 >= 1.8.1 libgit2 < 1.9.0
```
but PKG_CONFIG_PATH (nix-store version) is
```
/nix/store/bi07nywzpydih5v50jldxmc4pihan9fb-libgit2-1.7.2-dev/lib/pkgconfig
```
So we're required to update libgit2 `1.7.2` -> `1.8.1`.
