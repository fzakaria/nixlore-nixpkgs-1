From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] python3Packages.qiskit-aer: mark as broken on darwin
Date: Tue, 19 Nov 2024 09:24:29 +0000
Message-ID: <357208.patch.cf8099f71fd4@nixpkgs.nixlore.dev>
In-Reply-To: <357208@nixpkgs.nixlore.dev>
References: <357208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357208/commits/cf8099f71fd4909c12a267ae0696c12bc4e9c2f4
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qiskit-aer/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/qiskit-aer/default.nix b/pkgs/development/python-modules/qiskit-aer/default.nix
index fbddc8afd082..a4f99229d000 100644
--- a/pkgs/development/python-modules/qiskit-aer/default.nix
+++ b/pkgs/development/python-modules/qiskit-aer/default.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  pythonOlder,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   blas,
@@ -76,6 +76,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "High performance simulators for Qiskit";
+    # broken on darwin for unknown reasons
+    broken = stdenv.isDarwin;
     homepage = "https://qiskit.github.io/qiskit-aer/";
     downloadPage = "https://github.com/QISKit/qiskit-aer/releases";
     changelog = "https://qiskit.github.io/qiskit-aer/release_notes.html";
