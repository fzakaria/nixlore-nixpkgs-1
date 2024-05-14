From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goflow2: move to by-name
Date: Tue, 14 May 2024 18:29:05 +0000
Message-ID: <311713.patch.bed919271ea1@nixpkgs.nixlore.dev>
In-Reply-To: <311713@nixpkgs.nixlore.dev>
References: <311713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311713/commits/bed919271ea1ea001f68a84b5a6cf2caade5f632
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goflow2/package.nix       | 34 +++++++++++++++++++++++
 pkgs/tools/networking/goflow2/default.nix | 31 ---------------------
 pkgs/top-level/all-packages.nix           |  2 --
 3 files changed, 34 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/by-name/go/goflow2/package.nix
 delete mode 100644 pkgs/tools/networking/goflow2/default.nix

diff --git a/pkgs/by-name/go/goflow2/package.nix b/pkgs/by-name/go/goflow2/package.nix
new file mode 100644
index 000000000000..e360c5253ef9
--- /dev/null
+++ b/pkgs/by-name/go/goflow2/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+let
+  version = "2.1.3";
+in
+buildGoModule {
+  pname = "goflow2";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "netsampler";
+    repo = "goflow2";
+    rev = "v${version}";
+    hash = "sha256-wtvBkk+Y4koGDGN+N/w4FsdejgpCIio0g2QV35Pr/fo=";
+  };
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.version=${version}"
+  ];
+
+  vendorHash = "sha256-qcWeIg278V2bgFGpWwUT5JCblxfBv0/gWV1oXul/nCQ=";
+
+  meta = {
+    description = "High performance sFlow/IPFIX/NetFlow Collector";
+    homepage = "https://github.com/netsampler/goflow2";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ isabelroses ];
+  };
+}
diff --git a/pkgs/tools/networking/goflow2/default.nix b/pkgs/tools/networking/goflow2/default.nix
deleted file mode 100644
index 6edd9b87f657..000000000000
--- a/pkgs/tools/networking/goflow2/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-buildGoModule rec {
-  pname = "goflow2";
-  version = "2.1.3";
-
-  src = fetchFromGitHub {
-    owner = "netsampler";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-wtvBkk+Y4koGDGN+N/w4FsdejgpCIio0g2QV35Pr/fo=";
-  };
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X=main.version=${version}"
-  ];
-
-  vendorHash = "sha256-qcWeIg278V2bgFGpWwUT5JCblxfBv0/gWV1oXul/nCQ=";
-
-  meta = with lib; {
-    description = "High performance sFlow/IPFIX/NetFlow Collector";
-    homepage = "https://github.com/netsampler/goflow2";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ isabelroses ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 70c7e48a82bb..d97be74a0d8a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1841,8 +1841,6 @@ with pkgs;
 
   goflow = callPackage ../tools/networking/goflow { };
 
-  goflow2 = callPackage ../tools/networking/goflow2 { };
-
   gofu = callPackage ../applications/misc/gofu { };
 
   godspeed = callPackage ../tools/networking/godspeed { };
