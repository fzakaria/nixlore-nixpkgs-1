From: "Ingo Blechschmidt" <iblech@speicherleck.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] googler: unbreak by incorporating a contributed patch
Date: Thu, 25 Jan 2024 17:16:30 +0000
Message-ID: <283803.patch.5a22aa274bf6@nixpkgs.nixlore.dev>
In-Reply-To: <283803@nixpkgs.nixlore.dev>
References: <283803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283803/commits/5a22aa274bf6617e7a09acbbe4d0ef198c8b0fb0
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/googler/default.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/googler/default.nix b/pkgs/applications/misc/googler/default.nix
index a7cd5ec64abd..702379f30f09 100644
--- a/pkgs/applications/misc/googler/default.nix
+++ b/pkgs/applications/misc/googler/default.nix
@@ -1,16 +1,23 @@
-{ lib, stdenv, fetchFromGitHub, python, installShellFiles }:
+{ lib, stdenv, fetchFromGitHub, python, installShellFiles, fetchpatch }:
 
 stdenv.mkDerivation rec {
   pname = "googler";
-  version = "4.3.2";
+  version = "unstable-2024-01-05";
 
   src = fetchFromGitHub {
     owner = "jarun";
     repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-PgWg396AQ15CAnfTXGDpSg1UXx7mNCtknEjJd/KV4MU=";
+    rev = "f55837974ae0566acd8125f59f5948be20e03b41";
+    sha256 = "sha256-kvN4i9faD82NL6e20tfIedjQsDburlLFYawQMZDmhCA=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/raffaelewylde/googler/commit/b974abc0903e7832b1d392cf26c46d04f6b36a63.patch";
+      sha256 = "sha256-Q2GUjADHu2hHUWdibPGf4kgj5z3G5RISXHP2DVRO32U=";
+    })
+  ];
+
   buildInputs = [ python ];
 
   nativeBuildInputs = [ installShellFiles ];
