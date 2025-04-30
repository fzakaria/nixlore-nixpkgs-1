From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python313Packages.mitmproxy-linux: 0.11.5 -> 0.12.3, remove things duplicated and in sync with mitmproxy-rs
Date: Wed, 30 Apr 2025 13:02:36 +0000
Message-ID: <403044.patch.10db73fe5f64@nixpkgs.nixlore.dev>
In-Reply-To: <403044@nixpkgs.nixlore.dev>
References: <403044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403044/commits/10db73fe5f64ba627382ba17831f2db8c8564a73
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mitmproxy/mitmproxy_rs/blob/v0.12.3/CHANGELOG.md
---
 .../mitmproxy-linux/default.nix               | 37 ++++++-------------
 1 file changed, 12 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/python-modules/mitmproxy-linux/default.nix b/pkgs/development/python-modules/mitmproxy-linux/default.nix
index 6e6478127324..1b4cb3a8590c 100644
--- a/pkgs/development/python-modules/mitmproxy-linux/default.nix
+++ b/pkgs/development/python-modules/mitmproxy-linux/default.nix
@@ -2,23 +2,15 @@
   lib,
   buildPythonPackage,
   bpf-linker,
-  fetchFromGitHub,
   rustPlatform,
-  mitmproxy,
+  mitmproxy-rs,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage {
   pname = "mitmproxy-linux";
-  version = "0.11.5";
+  inherit (mitmproxy-rs) version src cargoDeps;
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "mitmproxy";
-    repo = "mitmproxy_rs";
-    tag = "v${version}";
-    hash = "sha256-vC+Vsv7UWjkO+6lm7gAb91Ig04Y7r9gYQoz6R9xpxsA=";
-  };
-
   postPatch = ''
     substituteInPlace mitmproxy-linux/build.rs \
       --replace-fail '"-Z",' "" \
@@ -28,11 +20,6 @@ buildPythonPackage rec {
       --replace-fail 'build-std = ["core"]' ""
   '';
 
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit pname version src;
-    hash = "sha256-CFsefq1zQLIYjZcfoy3afYfP/0MlBoi9kVx7FVGEKr0=";
-  };
-
   RUSTFLAGS = "-C target-feature=";
   RUSTC_BOOTSTRAP = 1;
 
@@ -49,13 +36,13 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "mitmproxy_linux" ];
 
-  meta = {
-    description = "Rust bits in mitmproxy";
-    homepage = "https://github.com/mitmproxy/mitmproxy_rs/tree/main/mitmproxy-linux";
-    changelog = "https://github.com/mitmproxy/mitmproxy_rs/blob/${src.rev}/CHANGELOG.md#${
-      lib.replaceStrings [ "." ] [ "" ] version
-    }";
-    license = lib.licenses.mit;
-    inherit (mitmproxy.meta) maintainers;
-  };
+  meta =
+    {
+      inherit (mitmproxy-rs.meta) changelog license maintainers;
+    }
+    // {
+      description = "Linux Rust bits in mitmproxy";
+      homepage = "https://github.com/mitmproxy/mitmproxy_rs/tree/main/mitmproxy-linux";
+      platforms = lib.platforms.linux;
+    };
 }
