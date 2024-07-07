From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librenms: add patches for CVE-2024-32461, CVE-2024-32479 & CVE-2024-32480
Date: Sun, 07 Jul 2024 22:05:13 +0000
Message-ID: <325361.patch.4250b09a2d0c@nixpkgs.nixlore.dev>
In-Reply-To: <325361@nixpkgs.nixlore.dev>
References: <325361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325361/commits/4250b09a2d0c03ad364a30b84c0cc78aa1af70b9
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/librenms/default.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/servers/monitoring/librenms/default.nix b/pkgs/servers/monitoring/librenms/default.nix
index 58b4e5619564..cd73c04c4703 100644
--- a/pkgs/servers/monitoring/librenms/default.nix
+++ b/pkgs/servers/monitoring/librenms/default.nix
@@ -1,5 +1,6 @@
 { lib
 , fetchFromGitHub
+, fetchpatch
 , unixtools
 , php82
 , python3
@@ -33,6 +34,24 @@ in phpPackage.buildComposerProject rec {
     sha256 = "sha256-glcD9AhxkvMmGo/7/RhQFeOtvHJ4pSiEFxaAjeVrTaI=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2024-32461.patch";
+      url = "https://github.com/librenms/librenms/commit/d29201fce134347f891102699fbde7070debee33.patch";
+      hash = "sha256-uKhMcKUsE0E1OvE4AlfX+mkHyLu7Xqq7oS86hj0H0fo=";
+    })
+    (fetchpatch {
+      name = "CVE-2024-32479.patch";
+      url = "https://github.com/librenms/librenms/commit/19344f0584d4d6d4526fdf331adc60530e3f685b.patch";
+      hash = "sha256-O6w/YIq1jrc3YJ65e4R6fw3PUgbaYZV/8sdAo5yf7Iw=";
+    })
+    (fetchpatch {
+      name = "CVE-2024-32480.patch";
+      url = "https://github.com/librenms/librenms/commit/83fe4b10c440d69a47fe2f8616e290ba2bd3a27c.patch";
+      hash = "sha256-8Fzh4EV35VyJG6aGzDQ/DVgWHnIxigirQ9dX5QIe3lg=";
+    })
+  ];
+
   vendorHash = "sha256-s6vdGfM7Ehy1bbkB44EQaHBBvTkpVw9yxhVsc/O8dHc=";
 
   php = phpPackage;
