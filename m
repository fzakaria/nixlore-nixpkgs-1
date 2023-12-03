From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rocm-runtime is still using gcc, is about to become broken by gcc13
Date: Sun, 03 Dec 2023 23:06:42 +0000
Message-ID: <271943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271943
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads up: even though it tries to `overrideCC` with `clang`, our `rocm-runtime` expression still uses `gcc` for a ton of stuff.

Try changing `default-gcc-version` in `pkgs/top-level/all-packages.nix` to `13` and you'll see the breakage.  I'm about to merge

- https://github.com/NixOS/nixpkgs/pull/268097

which does this, and it's going to break `rocmPackages`.  I tried to fix it, but the problem is very deep: you guys think you're using only clang, but in fact you're not.

Wanted to give you a heads-up.

cc: @lovesegfault @Madouura  @Flakebi

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271943
