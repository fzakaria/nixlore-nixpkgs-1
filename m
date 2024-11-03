From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix custom hardening settings when using `__structuredAttrs = true;`
Date: Sun, 03 Nov 2024 10:47:14 +0000
Message-ID: <353142.r2411827210@nixpkgs.nixlore.dev>
In-Reply-To: <353142@nixpkgs.nixlore.dev>
References: <353142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353142#pullrequestreview-2411827210
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Just finished rebuilding the world - LGTM.

I confirmed the test breaks on master, passes on this branch. I also played around with the test, changing stuff to confirm it works as intended.

I double checked manually, that the `NIX_HARDENING_ENABLE` variable is consistently set with both structuredAttrs and without.

---

I am still building the 4 packages that we know of which set hardening flags manually and have structuredAttrs enabled already:
- librandombytes
- scalapack
- postgresql
- texlive

Build failures here shouldn't stop us from doing this fix, though. We'd need to fix packages, too, but we can proceed with this PR already.

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
