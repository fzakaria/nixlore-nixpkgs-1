From: "Benno Bielmeier" <nix@bbenno.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graylog-6_2: init at 6.2.5
Date: Wed, 14 May 2025 19:45:44 +0000
Message-ID: <407143.patch.a222c46d3c13@nixpkgs.nixlore.dev>
In-Reply-To: <407143@nixpkgs.nixlore.dev>
References: <407143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407143/commits/a222c46d3c13b1bc18e3e143a331a345713d98ee
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/graylog/6.2.nix | 10 ++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/tools/misc/graylog/6.2.nix

diff --git a/pkgs/tools/misc/graylog/6.2.nix b/pkgs/tools/misc/graylog/6.2.nix
new file mode 100644
index 000000000000..84da5346e60d
--- /dev/null
+++ b/pkgs/tools/misc/graylog/6.2.nix
@@ -0,0 +1,10 @@
+{ callPackage, lib, ... }:
+let
+  buildGraylog = callPackage ./graylog.nix { };
+in
+buildGraylog {
+  version = "6.2.9";
+  hash = "sha256-udq/LDIgxoesKPkFp/U68Fc6OBQdyFTG3RfSsAINp8I=";
+  maintainers = with lib.maintainers; [ bbenno ];
+  license = lib.licenses.sspl;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f2c1dbde6923..b46bdc76c909 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3146,8 +3146,10 @@ with pkgs;
   inherit
     ({
       graylog-6_1 = callPackage ../tools/misc/graylog/6.1.nix { };
+      graylog-6_2 = callPackage ../tools/misc/graylog/6.2.nix { };
     })
     graylog-6_1
+    graylog-6_2
     ;
 
   graylogPlugins = recurseIntoAttrs (
