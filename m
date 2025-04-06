From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] honeycomb: Migrate to by-name
Date: Sun, 06 Apr 2025 16:23:05 +0000
Message-ID: <396592.patch.f32e350b857b@nixpkgs.nixlore.dev>
In-Reply-To: <396592@nixpkgs.nixlore.dev>
References: <396592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396592/commits/f32e350b857bf65641ee9559b8156db6929a556b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix scripts

Fix formatting.

run nixfmt on scripts.
---
 pkgs/by-name/ho/honeymarker/package.nix       | 24 +++++++++++++++++
 pkgs/by-name/ho/honeytail/package.nix         | 24 +++++++++++++++++
 pkgs/by-name/ho/honeyvent/package.nix         | 24 +++++++++++++++++
 .../tracing/honeycomb/honeymarker/default.nix | 27 -------------------
 .../honeycomb/honeymarker/versions.nix        |  6 -----
 .../tracing/honeycomb/honeytail/default.nix   | 27 -------------------
 .../tracing/honeycomb/honeytail/versions.nix  |  6 -----
 .../tracing/honeycomb/honeyvent/default.nix   | 27 -------------------
 .../tracing/honeycomb/honeyvent/versions.nix  |  6 -----
 pkgs/top-level/all-packages.nix               |  6 -----
 10 files changed, 72 insertions(+), 105 deletions(-)
 create mode 100644 pkgs/by-name/ho/honeymarker/package.nix
 create mode 100644 pkgs/by-name/ho/honeytail/package.nix
 create mode 100644 pkgs/by-name/ho/honeyvent/package.nix
 delete mode 100644 pkgs/servers/tracing/honeycomb/honeymarker/default.nix
 delete mode 100644 pkgs/servers/tracing/honeycomb/honeymarker/versions.nix
 delete mode 100644 pkgs/servers/tracing/honeycomb/honeytail/default.nix
 delete mode 100644 pkgs/servers/tracing/honeycomb/honeytail/versions.nix
 delete mode 100644 pkgs/servers/tracing/honeycomb/honeyvent/default.nix
 delete mode 100644 pkgs/servers/tracing/honeycomb/honeyvent/versions.nix

diff --git a/pkgs/by-name/ho/honeymarker/package.nix b/pkgs/by-name/ho/honeymarker/package.nix
new file mode 100644
index 000000000000..b1538db6752a
--- /dev/null
+++ b/pkgs/by-name/ho/honeymarker/package.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule rec {
+  pname = "honeymarker";
+  version = "0.2.1";
+  vendorHash = "sha256-ZuDobjC/nizZ7G0o/zVTQmDfDjcdBhfPcmkhgwFc7VU=";
+
+  src = fetchFromGitHub {
+    owner = "honeycombio";
+    repo = "honeymarker";
+    rev = "v${version}";
+    hash = "sha256-tiwX94CRvXnUYpiux94XhOj2abn1Uc+wjcDOmw79ab4=";
+  };
+
+  meta = with lib; {
+    description = "provides a simple CRUD interface for dealing with per-dataset markers on honeycomb.io";
+    homepage = "https://honeycomb.io/";
+    license = licenses.asl20;
+    maintainers = [ maintainers.iand675 ];
+  };
+}
diff --git a/pkgs/by-name/ho/honeytail/package.nix b/pkgs/by-name/ho/honeytail/package.nix
new file mode 100644
index 000000000000..f6b6ea561fd0
--- /dev/null
+++ b/pkgs/by-name/ho/honeytail/package.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule rec {
+  pname = "honeytail";
+  version = "1.6.0";
+  vendorHash = "sha256-LtiiLGLjhbfT49A6Fw5CbSbnmTHMxtcUssr+ayCVrvY=";
+
+  src = fetchFromGitHub {
+    owner = "honeycombio";
+    repo = "honeytail";
+    rev = "v${version}";
+    hash = "sha256-S0hIgNNzF1eNe+XJs+PT7EUIl5oJCXu+B/zQago4sf8=";
+  };
+
+  meta = with lib; {
+    description = "agent for ingesting log file data into honeycomb.io and making it available for exploration";
+    homepage = "https://honeycomb.io/";
+    license = licenses.asl20;
+    maintainers = [ maintainers.iand675 ];
+  };
+}
diff --git a/pkgs/by-name/ho/honeyvent/package.nix b/pkgs/by-name/ho/honeyvent/package.nix
new file mode 100644
index 000000000000..9b018da8a14f
--- /dev/null
+++ b/pkgs/by-name/ho/honeyvent/package.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule rec {
+  pname = "honeyvent";
+  version = "1.1.0";
+  vendorHash = null;
+
+  src = fetchFromGitHub {
+    owner = "honeycombio";
+    repo = "honeyvent";
+    rev = "v${version}";
+    hash = "sha256-yFQEOshjaH6fRCQ7IZChANI9guZlTXk35p1NzQvxUdI=";
+  };
+
+  meta = with lib; {
+    description = "CLI for sending individual events to honeycomb.io";
+    homepage = "https://honeycomb.io/";
+    license = licenses.asl20;
+    maintainers = [ maintainers.iand675 ];
+  };
+}
diff --git a/pkgs/servers/tracing/honeycomb/honeymarker/default.nix b/pkgs/servers/tracing/honeycomb/honeymarker/default.nix
deleted file mode 100644
index f916716c3eb5..000000000000
--- a/pkgs/servers/tracing/honeycomb/honeymarker/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-import ./versions.nix (
-  { version, sha256 }:
-  buildGoModule {
-    pname = "honeymarker";
-    inherit version;
-    vendorHash = "sha256-ZuDobjC/nizZ7G0o/zVTQmDfDjcdBhfPcmkhgwFc7VU=";
-
-    src = fetchFromGitHub {
-      owner = "honeycombio";
-      repo = "honeymarker";
-      rev = "v${version}";
-      hash = sha256;
-    };
-
-    meta = with lib; {
-      description = "provides a simple CRUD interface for dealing with per-dataset markers on honeycomb.io";
-      homepage = "https://honeycomb.io/";
-      license = licenses.asl20;
-      maintainers = [ maintainers.iand675 ];
-    };
-  }
-)
diff --git a/pkgs/servers/tracing/honeycomb/honeymarker/versions.nix b/pkgs/servers/tracing/honeycomb/honeymarker/versions.nix
deleted file mode 100644
index 60e6a537e42e..000000000000
--- a/pkgs/servers/tracing/honeycomb/honeymarker/versions.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-generic: {
-  v0_2_1 = generic {
-    version = "0.2.1";
-    sha256 = "sha256-tiwX94CRvXnUYpiux94XhOj2abn1Uc+wjcDOmw79ab4=";
-  };
-}
diff --git a/pkgs/servers/tracing/honeycomb/honeytail/default.nix b/pkgs/servers/tracing/honeycomb/honeytail/default.nix
deleted file mode 100644
index cebed31d7213..000000000000
--- a/pkgs/servers/tracing/honeycomb/honeytail/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-import ./versions.nix (
-  { version, sha256 }:
-  buildGoModule {
-    pname = "honeytail";
-    inherit version;
-    vendorHash = "sha256-LtiiLGLjhbfT49A6Fw5CbSbnmTHMxtcUssr+ayCVrvY=";
-
-    src = fetchFromGitHub {
-      owner = "honeycombio";
-      repo = "honeytail";
-      rev = "v${version}";
-      hash = sha256;
-    };
-
-    meta = with lib; {
-      description = "agent for ingesting log file data into honeycomb.io and making it available for exploration";
-      homepage = "https://honeycomb.io/";
-      license = licenses.asl20;
-      maintainers = [ maintainers.iand675 ];
-    };
-  }
-)
diff --git a/pkgs/servers/tracing/honeycomb/honeytail/versions.nix b/pkgs/servers/tracing/honeycomb/honeytail/versions.nix
deleted file mode 100644
index 295cc7c6353e..000000000000
--- a/pkgs/servers/tracing/honeycomb/honeytail/versions.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-generic: {
-  v1_6_0 = generic {
-    version = "1.6.0";
-    sha256 = "sha256-S0hIgNNzF1eNe+XJs+PT7EUIl5oJCXu+B/zQago4sf8=";
-  };
-}
diff --git a/pkgs/servers/tracing/honeycomb/honeyvent/default.nix b/pkgs/servers/tracing/honeycomb/honeyvent/default.nix
deleted file mode 100644
index 7f083e5c377f..000000000000
--- a/pkgs/servers/tracing/honeycomb/honeyvent/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-import ./versions.nix (
-  { version, sha256 }:
-  buildGoModule {
-    pname = "honeyvent";
-    inherit version;
-    vendorHash = null;
-
-    src = fetchFromGitHub {
-      owner = "honeycombio";
-      repo = "honeyvent";
-      rev = "v${version}";
-      hash = sha256;
-    };
-
-    meta = with lib; {
-      description = "CLI for sending individual events to honeycomb.io";
-      homepage = "https://honeycomb.io/";
-      license = licenses.asl20;
-      maintainers = [ maintainers.iand675 ];
-    };
-  }
-)
diff --git a/pkgs/servers/tracing/honeycomb/honeyvent/versions.nix b/pkgs/servers/tracing/honeycomb/honeyvent/versions.nix
deleted file mode 100644
index 1bf2443aa183..000000000000
--- a/pkgs/servers/tracing/honeycomb/honeyvent/versions.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-generic: {
-  v1_1_0 = generic {
-    version = "1.1.0";
-    sha256 = "sha256-yFQEOshjaH6fRCQ7IZChANI9guZlTXk35p1NzQvxUdI=";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f113b9da842e..54a88b47f180 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19551,12 +19551,6 @@ with pkgs;
     inherit (plasma5Packages) breeze-icons;
   };
 
-  honeymarker = callPackage ../servers/tracing/honeycomb/honeymarker { };
-
-  honeytail = callPackage ../servers/tracing/honeycomb/honeytail { };
-
-  honeyvent = callPackage ../servers/tracing/honeycomb/honeyvent { };
-
   swift-corelibs-libdispatch = swiftPackages.Dispatch;
 
   aitrack = libsForQt5.callPackage ../applications/misc/aitrack { };
