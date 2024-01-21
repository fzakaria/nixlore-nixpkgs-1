From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] system-path.nix: omit pkgs.netcat if it will fail to build
Date: Sun, 21 Jan 2024 01:50:20 +0000
Message-ID: <282461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282461
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

openbsd-netcat (aka pkgs.netcat) is part of libressl, which does not build on powerpc64le-linux.  Therefore, we must omit it from the default system path.

We should consider using gnu-netcat instead, since libressl is teetering on the edge of being unmaintained.

## Things done

- Built on platform(s)
  - [x] powerpc64le-linux

CC: @hlandau

---
GitHub: https://github.com/NixOS/nixpkgs/pull/282461
base-commit: 21788cb7ef9b9dd4cc168823f096c8996bae0465
