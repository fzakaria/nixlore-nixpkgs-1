From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icu: fix cross compilation
Date: Sat, 24 Feb 2024 04:19:02 +0000
Message-ID: <290761.c1962247164@nixpkgs.nixlore.dev>
In-Reply-To: <290761@nixpkgs.nixlore.dev>
References: <290761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290761#issuecomment-1962247164
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i've updated this PR to fix the eval error, built `tensorflow` to verify.

top-level/all-packages.nix calls icu using `callPackages` (plural):
```nix
icu-versions = callPackages ../development/libraries/icu { };
```

and then inherits the icu-versions members into the top-level scope. `callPackages` seems to mean that `icu/default.nix` can return ordinary derivations, and an override applied to any of the icu packages works by overriding the arguments received by `icu/default.nix` -- **not** `icu/make-icu.nix` (which is how it would have worked if the caller was using `lib.recurseIntoAttrs`).
