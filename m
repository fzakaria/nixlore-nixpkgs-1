From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] ocamlPackages.pyml: fix tests in sandbox
Date: Thu, 05 Jun 2025 16:37:12 +0000
Message-ID: <414281.patch.eec273f625a7@nixpkgs.nixlore.dev>
In-Reply-To: <414281@nixpkgs.nixlore.dev>
References: <414281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414281/commits/eec273f625a701ffbc39c9a4ad7e631c48a76123
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is disabled on the latest ocaml version, so its test
failures went under the radar. I discovered it by trying to build it
with ocaml-ng.ocamlPackages_5_1.pyml.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/ocaml-modules/pyml/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/ocaml-modules/pyml/default.nix b/pkgs/development/ocaml-modules/pyml/default.nix
index 2d63152d9f6b..52e00de5846e 100644
--- a/pkgs/development/ocaml-modules/pyml/default.nix
+++ b/pkgs/development/ocaml-modules/pyml/default.nix
@@ -5,6 +5,7 @@
   utop,
   python3,
   stdcompat,
+  writableTmpDirAsHomeHook,
 }:
 
 buildDunePackage rec {
@@ -18,6 +19,10 @@ buildDunePackage rec {
     sha256 = "sha256-0Yy5T/S3Npwt0XJmEsdXGg5AXYi9vV9UG9nMSzz/CEc=";
   };
 
+  nativeBuildInputs = [
+    writableTmpDirAsHomeHook
+  ];
+
   buildInputs = [
     utop
   ];
