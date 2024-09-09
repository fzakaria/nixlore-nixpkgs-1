From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] coqPackages.coq-lsp: enable for Coq 8.20
Date: Mon, 09 Sep 2024 06:40:16 +0000
Message-ID: <340691.patch.8a7cee192eb1@nixpkgs.nixlore.dev>
In-Reply-To: <340691@nixpkgs.nixlore.dev>
References: <340691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340691/commits/8a7cee192eb1bb3a7a878cff529b6ae1fe812c14
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/coq-lsp/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/coq-modules/coq-lsp/default.nix b/pkgs/development/coq-modules/coq-lsp/default.nix
index 2a6141c6c864..ee33c1a148b5 100644
--- a/pkgs/development/coq-modules/coq-lsp/default.nix
+++ b/pkgs/development/coq-modules/coq-lsp/default.nix
@@ -11,6 +11,7 @@
   release."0.1.9+8.17".sha256 = "sha256-BCsVRKSE9txeKgDfTsu7hQ6MebC+dX2AAqDF9iL7bYE=";
   release."0.2.0+8.18".sha256 = "sha256-OByBB1CLmj2N0AEieBXLVvP6OLGqi0HXra2jE9k3hXU=";
   release."0.2.0+8.19".sha256 = "sha256-G/UurWHxR2VzjClZCDHYcz7wAQAaYZt+DsADSXMybdk=";
+  release."0.2.0+8.20".sha256 = "sha256-+KRiYK+YCHC4R6/yDenRI8SqZiZ29X24xlDzegbPfrw=";
 
   inherit version;
   defaultVersion = with lib.versions; lib.switch coq.coq-version [
@@ -18,6 +19,7 @@
     { case = isEq "8.17"; out = "0.1.9+8.17"; }
     { case = isEq "8.18"; out = "0.2.0+8.18"; }
     { case = isEq "8.19"; out = "0.2.0+8.19"; }
+    { case = isEq "8.20"; out = "0.2.0+8.20"; }
   ] null;
 
   nativeBuildInputs = [ makeWrapper ];
