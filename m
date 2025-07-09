From: "Benno Bielmeier" <nix@bbenno.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graylog-6_3: init at 6.3.2
Date: Wed, 09 Jul 2025 13:28:50 +0000
Message-ID: <423783.patch.0c7d6b3f7b27@nixpkgs.nixlore.dev>
In-Reply-To: <423783@nixpkgs.nixlore.dev>
References: <423783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423783/commits/0c7d6b3f7b27d971d7eb31f71c8a8c44e278c268
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/graylog/6.3.nix | 10 ++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/tools/misc/graylog/6.3.nix

diff --git a/pkgs/tools/misc/graylog/6.3.nix b/pkgs/tools/misc/graylog/6.3.nix
new file mode 100644
index 000000000000..b843370ed607
--- /dev/null
+++ b/pkgs/tools/misc/graylog/6.3.nix
@@ -0,0 +1,10 @@
+{ callPackage, lib, ... }:
+let
+  buildGraylog = callPackage ./graylog.nix { };
+in
+buildGraylog {
+  version = "6.3.6";
+  hash = "sha256-rOENQaxjD4OQK4yCdVEeaCwJBzRhdIJ5nKUjNcmhvq8=";
+  maintainers = with lib.maintainers; [ bbenno ];
+  license = lib.licenses.sspl;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f2c1dbde6923..aa2f371b369d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3146,8 +3146,10 @@ with pkgs;
   inherit
     ({
       graylog-6_1 = callPackage ../tools/misc/graylog/6.1.nix { };
+      graylog-6_3 = callPackage ../tools/misc/graylog/6.3.nix { };
     })
     graylog-6_1
+    graylog-6_3
     ;
 
   graylogPlugins = recurseIntoAttrs (
