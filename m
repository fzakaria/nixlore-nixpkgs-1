From: "cipharius" <cipharius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: arcan: disable tracy
Date: Sun, 29 Jun 2025 20:06:02 +0000
Message-ID: <421103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421103
X-GitHub-Login: cipharius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Arcan package currently has tracy enabled by default which undermines arcan security.
Tracy integration is a debug tool and should always be opt-in.

I am not familiar with contributing to nixpkgs, so I would really appreciate if someone else could apply this one line fix:
```patch
diff --git a/pkgs/by-name/ar/arcan/package.nix b/pkgs/by-name/ar/arcan/package.nix
index 47f6f512d..5d3e02d8a 100644
--- a/pkgs/by-name/ar/arcan/package.nix
+++ b/pkgs/by-name/ar/arcan/package.nix
@@ -53,7 +53,7 @@
   useStaticLibuvc ? true,
   useStaticOpenAL ? true,
   useStaticSqlite ? true,
-  useTracy ? true,
+  useTracy ? false,
   # Configurable options
   sources ? callPackage ./sources.nix { },
 }:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/421103
