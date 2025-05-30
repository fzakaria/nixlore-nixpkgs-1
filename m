From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nyan: enable and fix strictDeps build
Date: Fri, 30 May 2025 21:46:03 +0000
Message-ID: <412485.patch.448a53ad54f5@nixpkgs.nixlore.dev>
In-Reply-To: <412485@nixpkgs.nixlore.dev>
References: <412485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412485/commits/448a53ad54f5a7cb1a5e6e8442c6e8e6627e1eb4
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ny/nyan/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ny/nyan/package.nix b/pkgs/by-name/ny/nyan/package.nix
index be3b8891c96a..6745f55cfaf2 100644
--- a/pkgs/by-name/ny/nyan/package.nix
+++ b/pkgs/by-name/ny/nyan/package.nix
@@ -20,9 +20,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-BtvMZaQutcPqTSCN5gxYUU3CQTyCns1ldkcnjwJOFa8=";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     clang
     cmake
+    flex
   ];
 
   buildInputs = [
