From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zls: 0.13.0 -> 0.14.0
Date: Sun, 09 Mar 2025 09:20:29 +0000
Message-ID: <387924.c2708753945@nixpkgs.nixlore.dev>
In-Reply-To: <387924@nixpkgs.nixlore.dev>
References: <387924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387924#issuecomment-2708753945
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While optional, perhaps, something like this would be nice as well:

```patch
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2d787cf1f43a..c3359e8b90d6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10775,6 +10775,10 @@ with pkgs;

   zigStdenv = if stdenv.cc.isZig then stdenv else lowPrio zig.passthru.stdenv;

+  zls = callPackage ../by-name/zl/zls/package.nix {
+    zig = zig_0_14;
+  };
+
   aroccPackages = recurseIntoAttrs (callPackage ../development/compilers/arocc {});
   arocc = aroccPackages.latest;

```

There is non-zero probability the next version of Zig will contain breaking changes as well.
