From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cbqn: also run FFI tests
Date: Mon, 21 Apr 2025 22:22:38 +0000
Message-ID: <400669.patch.a5a1cfad6d36@nixpkgs.nixlore.dev>
In-Reply-To: <400669@nixpkgs.nixlore.dev>
References: <400669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400669/commits/a5a1cfad6d36764edf9bd93797b02551df4b8adb
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/bqn/cbqn/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/interpreters/bqn/cbqn/default.nix b/pkgs/development/interpreters/bqn/cbqn/default.nix
index 4f450938f9a0..45a4df0278b2 100644
--- a/pkgs/development/interpreters/bqn/cbqn/default.nix
+++ b/pkgs/development/interpreters/bqn/cbqn/default.nix
@@ -63,6 +63,7 @@ stdenv.mkDerivation {
 
   dontConfigure = true;
 
+  doCheck = true;
   doInstallCheck = true;
 
   strictDeps = true;
@@ -94,6 +95,12 @@ stdenv.mkDerivation {
       cp -r ${sources.replxx.src}/* build/replxxLocal/
     '';
 
+  # Only uses in tree BQN executable, so doesn't make sense in installCheckPhase
+  checkFlags = [
+    "-C"
+    "test/ffi"
+  ];
+
   installPhase =
     ''
       runHook preInstall
