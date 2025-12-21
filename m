From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeBinaryWrapper: build static wrappers on static platforms
Date: Sun, 21 Dec 2025 17:22:34 +0000
Message-ID: <320138.c3679116673@nixpkgs.nixlore.dev>
In-Reply-To: <320138@nixpkgs.nixlore.dev>
References: <320138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320138#issuecomment-3679116673
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should not try to replicate the same as the static adapter, but just use the `NIX_CFLAGS...` variables that are already set.

These `NIX_CFLAGS_...` are unset on purpose for makeBinaryWrapper ever since https://github.com/NixOS/nixpkgs/pull/164163.

I see roughly the following options:
- Do something similar to this PR, i.e. recreate the same logic as in the static adapater in makeBinaryWrapper. We'd need to handle darwin, too. Possibly other adapters need the same, now or in the future.
- Remove the `local NIX_CFLAGS_...` override and try to filter its contents somehow, to only get supported flags. Don't even know how.
- Remove the `local NIX_CFLAGS_...` override and try to always run `makeBinaryWrapper` with the CC provided by the derivation - and then only fallback to the cc that is currently used when its not otherwise available.
