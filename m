From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] agda: fixes for 2.8.0
Date: Thu, 10 Jul 2025 23:14:36 +0000
Message-ID: <424180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424180
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some changes for the [Agda 2.8.0 release](https://hackage.haskell.org/package/Agda-2.8.0/changelog), which is now in `haskell-updates`:

- Generate the core library interface files which are no longer generated automatically after https://github.com/agda/agda/pull/7719 and https://github.com/agda/agda/pull/7932.
- Use the [new `--build-library` mode](https://github.com/agda/agda/pull/7682) to build libraries instead of relying on ad-hoc `Everything` files. This simplifies most derivations (except cubical-mini which imports generated `Everything` files from non-generated modules).
- Update some libraries. We probably want to wait for https://github.com/agda/agda-stdlib/issues/2749 and https://github.com/agda/cubical/pull/1222 as well.

~~(Don't try to build this yet, nothing's in the cache.)~~

Closes https://github.com/NixOS/nixpkgs/issues/417293

---
GitHub: https://github.com/NixOS/nixpkgs/pull/424180
base-commit: f10aa089db94e6cde05301bec58998ac28c1f0fd
