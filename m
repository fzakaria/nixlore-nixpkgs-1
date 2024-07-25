From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/35] gist: move to by-name
Date: Thu, 25 Jul 2024 20:39:43 +0000
Message-ID: <329997.patch.06e0eef0f743@nixpkgs.nixlore.dev>
In-Reply-To: <329997@nixpkgs.nixlore.dev>
References: <329997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329997/commits/06e0eef0f743a587aa74ff778729ae230d8198a8
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gist/package.nix | 17 +++++++++++++++++
 pkgs/tools/text/gist/default.nix | 17 -----------------
 pkgs/top-level/all-packages.nix  |  2 --
 3 files changed, 17 insertions(+), 19 deletions(-)
 create mode 100644 pkgs/by-name/gi/gist/package.nix
 delete mode 100644 pkgs/tools/text/gist/default.nix

diff --git a/pkgs/by-name/gi/gist/package.nix b/pkgs/by-name/gi/gist/package.nix
new file mode 100644
index 000000000000..d2676b379970
--- /dev/null
+++ b/pkgs/by-name/gi/gist/package.nix
@@ -0,0 +1,17 @@
+{ buildRubyGem, lib, ruby }:
+
+buildRubyGem rec {
+  inherit ruby;
+  name = "${gemName}-${version}";
+  gemName = "gist";
+  version = "6.0.0";
+  source.sha256 = "0qnd1jqd7b04871v4l73grcmi7c0pivm8nsfrqvwivm4n4b3c2hd";
+
+  meta = with lib; {
+    description = "Upload code to https://gist.github.com (or github enterprise)";
+    homepage = "http://defunkt.io/gist/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ zimbatm ];
+    platforms = ruby.meta.platforms;
+  };
+}
diff --git a/pkgs/tools/text/gist/default.nix b/pkgs/tools/text/gist/default.nix
deleted file mode 100644
index d2676b379970..000000000000
--- a/pkgs/tools/text/gist/default.nix
+++ /dev/null
@@ -1,17 +0,0 @@
-{ buildRubyGem, lib, ruby }:
-
-buildRubyGem rec {
-  inherit ruby;
-  name = "${gemName}-${version}";
-  gemName = "gist";
-  version = "6.0.0";
-  source.sha256 = "0qnd1jqd7b04871v4l73grcmi7c0pivm8nsfrqvwivm4n4b3c2hd";
-
-  meta = with lib; {
-    description = "Upload code to https://gist.github.com (or github enterprise)";
-    homepage = "http://defunkt.io/gist/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ zimbatm ];
-    platforms = ruby.meta.platforms;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7f747384b2c1..d638859738fb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5331,8 +5331,6 @@ with pkgs;
 
   girsh = callPackage ../tools/networking/girsh { };
 
-  gist = callPackage ../tools/text/gist { };
-
   gitjacker = callPackage ../tools/security/gitjacker { };
 
   gixy = callPackage ../tools/admin/gixy { };
