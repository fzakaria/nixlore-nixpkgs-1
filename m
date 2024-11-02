From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: fix `hardeningEnable` with `__structuredAttrs = true;`
Date: Sat, 02 Nov 2024 14:25:25 +0000
Message-ID: <353131.c2453007518@nixpkgs.nixlore.dev>
In-Reply-To: <353131@nixpkgs.nixlore.dev>
References: <353131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353131#issuecomment-2453007518
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In other words, this _only_ applies to derivations that have both custom hardening settings _and_ `__structuredAttrs = true;`.

We have this case 4 times on master currently:
- `librandombytes`
- `scalapack`
- `postgresql`
- `texlive`

The case for postgresql was introduced in this cycle and is understood, but we'll need to look at the other cases. Seems like the respective hardening settings should not take effect right now as well?
