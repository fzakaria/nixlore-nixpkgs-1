From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/3]_fixup!_oculante:_0.9.1_=E2=86=92_0.9.2?=
Date: Wed, 26 Feb 2025 15:04:03 +0000
Message-ID: <385273.patch.f71c685aab64@nixpkgs.nixlore.dev>
In-Reply-To: <385273@nixpkgs.nixlore.dev>
References: <385273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385273/commits/f71c685aab6466a16867cc4ec4ce4c55600845d8
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/oculante/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/oc/oculante/package.nix b/pkgs/by-name/oc/oculante/package.nix
index d1425c3210a9..2ee4cb7de621 100644
--- a/pkgs/by-name/oc/oculante/package.nix
+++ b/pkgs/by-name/oc/oculante/package.nix
@@ -62,6 +62,10 @@ rustPlatform.buildRustPackage rec {
       darwin.libobjc
     ];
 
+  preBuild = ''
+    export HOME="$(mktemp -d)"
+  '';
+
   checkFlags = [
     "--skip=bench"
     "--skip=tests::net" # requires network access
