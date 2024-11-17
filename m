From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.nanobind: fix building on x86_64-darwin
Date: Sun, 17 Nov 2024 19:41:09 +0000
Message-ID: <356791.patch.ff69f9830ecd@nixpkgs.nixlore.dev>
In-Reply-To: <356791@nixpkgs.nixlore.dev>
References: <356791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356791/commits/ff69f9830ecdcf8225c35747b822883d7003bb42
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/278210451
(cherry picked from commit 8ad4f734c801c78c62286dd9ca5b5599cda2f58a)
---
 pkgs/development/python-modules/nanobind/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/nanobind/default.nix b/pkgs/development/python-modules/nanobind/default.nix
index 63070760c9b4..76f2e9a58d76 100644
--- a/pkgs/development/python-modules/nanobind/default.nix
+++ b/pkgs/development/python-modules/nanobind/default.nix
@@ -1,7 +1,9 @@
 {
   lib,
   stdenv,
+  apple-sdk_11,
   buildPythonPackage,
+  darwinMinVersionHook,
   fetchFromGitHub,
   pythonOlder,
 
@@ -46,6 +48,14 @@ buildPythonPackage rec {
   ];
 
   dependencies = [ eigen ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    # error: aligned deallocation function of type 'void (void *, std::align_val_t) noexcept' is only available on macOS 10.13 or newer
+    (darwinMinVersionHook "10.13")
+
+    apple-sdk_11
+  ];
+
   dontUseCmakeBuildDir = true;
 
   preCheck = ''
