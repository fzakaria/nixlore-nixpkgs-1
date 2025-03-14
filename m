From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: fix cross for FreeBSD
Date: Fri, 14 Mar 2025 21:24:32 +0000
Message-ID: <387727.c2725808182@nixpkgs.nixlore.dev>
In-Reply-To: <387727@nixpkgs.nixlore.dev>
References: <387727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387727#issuecomment-2725808182
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, essentially this PR currently has two kinds of changes:
- Those related to make postgresql itself build. `-export_dynamic`, `uuid` and `locale` stuff. All those changes are good to go (with minor adjustments to the conditions for the flag, see the other comment).
- The changes to pg_config, which are not required to make PostgreSQL itself build, but to build extensions against it.

The pg_config approach in #388807 seems to be good. Let's get rid of the pg_config stuff here - and then we can go ahead with this.

---

One thing I would also like to be able to build is `pkgsCross.x86_64-freebsd.pkgsStatic.postgresql` (and most importantly `libpq`). Currently, there are two dependencies failing to build in the static overlay for that: `tzdata` and `openssl` - I did not dig deeper after that, yet. Maybe you could have a look at those, too, @rhelmot? The tzdata could probably be worked around, but OpenSSL would be important to eventually ship static executables for FreeBSD with libpq in them.
