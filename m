From: "Benno Bielmeier" <nix@bbenno.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graylog-6_1: init at 6.1.8
Date: Mon, 05 May 2025 09:54:35 +0000
Message-ID: <404325.patch.b6ca4cb65820@nixpkgs.nixlore.dev>
In-Reply-To: <404325@nixpkgs.nixlore.dev>
References: <404325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404325/commits/b6ca4cb658203190449da47c9ebf021a2ff90084
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also follow the _recommendation for new packages with multiple versions_
in pkgs/by-name/README.md

(cherry picked from commit ad312d303cbb318730cbf5bc1339285d059bc253)
---
 pkgs/tools/misc/graylog/6.1.nix | 10 ++++++++++
 pkgs/top-level/all-packages.nix |  7 +++++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/tools/misc/graylog/6.1.nix

diff --git a/pkgs/tools/misc/graylog/6.1.nix b/pkgs/tools/misc/graylog/6.1.nix
new file mode 100644
index 000000000000..18384af3f714
--- /dev/null
+++ b/pkgs/tools/misc/graylog/6.1.nix
@@ -0,0 +1,10 @@
+{ callPackage, lib, ... }:
+let
+  buildGraylog = callPackage ./graylog.nix { };
+in
+buildGraylog {
+  version = "6.1.8";
+  hash = "sha256-omyV4BSY9SWDFyLcQCr0+LcjRecw9C1HtvsnCJrZX1U=";
+  maintainers = with lib.maintainers; [ bbenno ];
+  license = lib.licenses.sspl;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 21bd77e5e152..d156c54fc9bb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4086,6 +4086,13 @@ with pkgs;
 
   graylog-6_0 = callPackage ../tools/misc/graylog/6.0.nix { };
 
+  inherit
+    ({
+      graylog-6_1 = callPackage ../tools/misc/graylog/6.1.nix { };
+    })
+    graylog-6_1
+    ;
+
   graylogPlugins = recurseIntoAttrs (callPackage ../tools/misc/graylog/plugins.nix { });
 
   graphviz = callPackage ../tools/graphics/graphviz {
