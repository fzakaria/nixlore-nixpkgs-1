From: "Benno Bielmeier" <nix@bbenno.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graylog-6_1: init at 6.1.8
Date: Sun, 24 Nov 2024 18:37:13 +0000
Message-ID: <358783.patch.ad312d303cbb@nixpkgs.nixlore.dev>
In-Reply-To: <358783@nixpkgs.nixlore.dev>
References: <358783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358783/commits/ad312d303cbb318730cbf5bc1339285d059bc253
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also follow the _recommendation for new packages with multiple versions_
in pkgs/by-name/README.md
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
index 34ef087548c4..90e2eb74282e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3477,6 +3477,13 @@ with pkgs;
 
   graylog-6_0 = callPackage ../tools/misc/graylog/6.0.nix { };
 
+  inherit
+    ({
+      graylog-6_1 = callPackage ../tools/misc/graylog/6.1.nix { };
+    })
+    graylog-6_1
+    ;
+
   graylogPlugins = recurseIntoAttrs (
     callPackage ../tools/misc/graylog/plugins.nix { graylogPackage = graylog-6_0; }
   );
