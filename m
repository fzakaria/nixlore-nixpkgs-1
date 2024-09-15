From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxqt-build-tools: fix invalid setup-hook
Date: Sun, 15 Sep 2024 02:52:02 +0000
Message-ID: <341934.c2351322051@nixpkgs.nixlore.dev>
In-Reply-To: <341934@nixpkgs.nixlore.dev>
References: <341934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341934#issuecomment-2351322051
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Further update, I wrote some test derivations to determine how things work internally because I unfortunately could not find any documented code (or actually any code) on how `postHooks` is called.

It turns out that me removing `setupHook` from the nativeBuildInputs is the reason why the cmakeFlags aren't propagating. This was hard to notice in the original derivation because of the top-level `rec`.

What I still find very confusing is that both `postHook` AND `postHooks` work, yet I only see `postHook` documented in `pkgs/stdenv/generic/setup.sh` as seen here: https://github.com/NixOS/nixpkgs/blob/d046abc67736e6f5bc86f796f9fdb4a40a98bf68/pkgs/stdenv/generic/setup.sh#L1747

What is happening ..
