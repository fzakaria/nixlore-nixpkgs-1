From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Detangle Python `krb5` dependency mess
Date: Thu, 08 Aug 2024 14:49:18 +0000
Message-ID: <333058.c2276020885@nixpkgs.nixlore.dev>
In-Reply-To: <333058@nixpkgs.nixlore.dev>
References: <333058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333058#issuecomment-2276020885
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Disambiguated Python packages that _mean_ the top-level systems `krb5` by having them use `pkgs.krb5` (is there a better way to do this?)

We'd normally use `inherit (pkgs) krb5` in `python-packages.nix`.

> Refactored packages that copy/pasted `pyspnego[kerberos]`'s optional dependencies to instead use `pyspnego.optional-dependencies.kerberos` directly. This preserves the intent better and makes the fix apply to those places as well.

I think we should only do this if upstream depends on `pyspnego[kerberos]` rather than each individual package.
