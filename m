From: "Emil Thorsoe" <jekarlson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] psmisc: fall back to stat when statx fails
Date: Tue, 12 Dec 2023 10:38:59 +0000
Message-ID: <273747.patch.55da023af112@nixpkgs.nixlore.dev>
In-Reply-To: <273747@nixpkgs.nixlore.dev>
References: <273747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273747/commits/55da023af112caeb4e57d2f5d97adab4c1ca0568
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/psmisc/default.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/os-specific/linux/psmisc/default.nix b/pkgs/os-specific/linux/psmisc/default.nix
index f269c9146df4..93b1080029c7 100644
--- a/pkgs/os-specific/linux/psmisc/default.nix
+++ b/pkgs/os-specific/linux/psmisc/default.nix
@@ -5,6 +5,7 @@
 , automake
 , gettext
 , ncurses
+, fetchpatch
 }:
 
 stdenv.mkDerivation rec {
@@ -18,6 +19,21 @@ stdenv.mkDerivation rec {
     hash = "sha256-TjnOn8a7HAgt11zcM0i5DM5ERmsvLJHvo1e5FOsl6IA=";
   };
 
+  patches = [
+    # Upstream patches to be released in the next version
+    (fetchpatch {
+      name = "fallback-to-stat-on-enosys.diff";
+      url = "https://gitlab.com/psmisc/psmisc/-/commit/c22d1e4edbfec6e24346cd8d89b822cb07cd6f5c.patch";
+      sha256 = "sha256-X6oEsxNgbywfeucSkhMSq6fVrfWmCg67bF11pUBc2zU=";
+      excludes = [ "ChangeLog" ];
+    })
+    (fetchpatch {
+      name = "fallback-to-stat-on-einval.diff";
+      url = "https://gitlab.com/psmisc/psmisc/-/commit/d681ce822066cb474b491c691b54fa901d08c002.patch";
+      sha256 = "sha256-m6NaKWdRz0XupMxm2m67kZnkEslSFZpqeCdhZU1lNgk=";
+    })
+  ];
+
   nativeBuildInputs = [ autoconf automake gettext ];
   buildInputs = [ ncurses ];
 
