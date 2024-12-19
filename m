From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] softmaker-office-nx: init at 1222
Date: Thu, 19 Dec 2024 10:37:11 +0000
Message-ID: <366490.patch.603f344acc91@nixpkgs.nixlore.dev>
In-Reply-To: <366490@nixpkgs.nixlore.dev>
References: <366490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366490/commits/603f344acc9164a2486a127d9aeb4cf95c9a7ba8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/office/softmaker/generic.nix |  2 +-
 .../office/softmaker/softmaker-office-nx.nix  | 32 ++++++++++++++++++
 .../office/softmaker/softmaker-office.nix     | 33 +++++++++++++++++++
 .../office/softmaker/softmaker_office.nix     | 33 -------------------
 pkgs/top-level/all-packages.nix               | 17 ++++++++--
 5 files changed, 81 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/applications/office/softmaker/softmaker-office-nx.nix
 create mode 100644 pkgs/applications/office/softmaker/softmaker-office.nix
 delete mode 100644 pkgs/applications/office/softmaker/softmaker_office.nix

diff --git a/pkgs/applications/office/softmaker/generic.nix b/pkgs/applications/office/softmaker/generic.nix
index a3fee9a114de..b92a994bd701 100644
--- a/pkgs/applications/office/softmaker/generic.nix
+++ b/pkgs/applications/office/softmaker/generic.nix
@@ -46,7 +46,7 @@ in
 stdenv.mkDerivation {
   inherit pname src;
 
-  version = "${edition}.${version}";
+  version = if edition != "" then "${edition}.${version}" else version;
 
   nativeBuildInputs = [
     autoPatchelfHook
diff --git a/pkgs/applications/office/softmaker/softmaker-office-nx.nix b/pkgs/applications/office/softmaker/softmaker-office-nx.nix
new file mode 100644
index 000000000000..f6b152df6883
--- /dev/null
+++ b/pkgs/applications/office/softmaker/softmaker-office-nx.nix
@@ -0,0 +1,32 @@
+{
+  callPackage,
+  fetchurl,
+
+  # This is a bit unusual, but makes version and hash easily
+  # overridable. This is useful when the upstream archive was replaced
+  # and nixpkgs is not in sync yet.
+  officeVersion ? {
+    version = "1222";
+    edition = "";
+    hash = "sha256-8ya9RYpd9G5SITYOpvhxjQE8ieV8TuAApkjNwCf9nHs=";
+  },
+
+  ...
+}@args:
+
+callPackage ./generic.nix (
+  args
+  // rec {
+    inherit (officeVersion) version edition;
+
+    pname = "softmaker-office-nx";
+    suiteName = "SoftMaker Office NX";
+
+    src = fetchurl {
+      inherit (officeVersion) hash;
+      url = "https://www.softmaker.net/down/softmaker-office-nx-${version}-amd64.tgz";
+    };
+
+    archive = "officenx.tar.lzma";
+  }
+)
diff --git a/pkgs/applications/office/softmaker/softmaker-office.nix b/pkgs/applications/office/softmaker/softmaker-office.nix
new file mode 100644
index 000000000000..8cc4bfada5c9
--- /dev/null
+++ b/pkgs/applications/office/softmaker/softmaker-office.nix
@@ -0,0 +1,33 @@
+{
+  callPackage,
+  fetchurl,
+
+  # This is a bit unusual, but makes version and hash easily
+  # overridable. This is useful when people have an older version of
+  # Softmaker Office or when the upstream archive was replaced and
+  # nixpkgs is not in sync yet.
+  officeVersion ? {
+    version = "1222";
+    edition = "2024";
+    hash = "sha256-eyYBK5ZxPcBakOvXUQZIU2aftyH6PXh/rtqC/1BJhg4=";
+  },
+
+  ...
+}@args:
+
+callPackage ./generic.nix (
+  args
+  // rec {
+    inherit (officeVersion) version edition;
+
+    pname = "softmaker-office";
+    suiteName = "SoftMaker Office";
+
+    src = fetchurl {
+      inherit (officeVersion) hash;
+      url = "https://www.softmaker.net/down/softmaker-office-${edition}-${version}-amd64.tgz";
+    };
+
+    archive = "office${edition}.tar.lzma";
+  }
+)
diff --git a/pkgs/applications/office/softmaker/softmaker_office.nix b/pkgs/applications/office/softmaker/softmaker_office.nix
deleted file mode 100644
index 8cc4bfada5c9..000000000000
--- a/pkgs/applications/office/softmaker/softmaker_office.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  callPackage,
-  fetchurl,
-
-  # This is a bit unusual, but makes version and hash easily
-  # overridable. This is useful when people have an older version of
-  # Softmaker Office or when the upstream archive was replaced and
-  # nixpkgs is not in sync yet.
-  officeVersion ? {
-    version = "1222";
-    edition = "2024";
-    hash = "sha256-eyYBK5ZxPcBakOvXUQZIU2aftyH6PXh/rtqC/1BJhg4=";
-  },
-
-  ...
-}@args:
-
-callPackage ./generic.nix (
-  args
-  // rec {
-    inherit (officeVersion) version edition;
-
-    pname = "softmaker-office";
-    suiteName = "SoftMaker Office";
-
-    src = fetchurl {
-      inherit (officeVersion) hash;
-      url = "https://www.softmaker.net/down/softmaker-office-${edition}-${version}-amd64.tgz";
-    };
-
-    archive = "office${edition}.tar.lzma";
-  }
-)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 80c4c74d6161..fbcb1b34709e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13945,7 +13945,12 @@ with pkgs;
     jre = jre8; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
   };
 
-  freeoffice = callPackage ../applications/office/softmaker/freeoffice.nix { };
+  inherit
+    ({
+      freeoffice = callPackage ../applications/office/softmaker/freeoffice.nix { };
+    })
+    freeoffice
+    ;
 
   inherit (xorg) xlsfonts;
 
@@ -14958,7 +14963,15 @@ with pkgs;
 
   smtube = libsForQt5.callPackage ../applications/video/smtube { };
 
-  softmaker-office = callPackage ../applications/office/softmaker/softmaker_office.nix { };
+  inherit
+    ({
+      softmaker-office = callPackage ../applications/office/softmaker/softmaker-office.nix { };
+      softmaker-office-nx = callPackage ../applications/office/softmaker/softmaker-office-nx.nix { };
+    })
+    softmaker-office
+    softmaker-office-nx
+    ;
+
 
   synapse-bt = callPackage ../applications/networking/p2p/synapse-bt {
     inherit (darwin.apple_sdk.frameworks) CoreServices Security;
