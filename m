From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] guile-config: fix cross build
Date: Wed, 29 Jan 2025 15:25:19 +0000
Message-ID: <377762.patch.dc450a713d45@nixpkgs.nixlore.dev>
In-Reply-To: <377762@nixpkgs.nixlore.dev>
References: <377762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377762/commits/dc450a713d455f93a20759646b6a83158a8306a8
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-config/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gu/guile-config/package.nix b/pkgs/by-name/gu/guile-config/package.nix
index 7881a5edf881..1513f1612957 100644
--- a/pkgs/by-name/gu/guile-config/package.nix
+++ b/pkgs/by-name/gu/guile-config/package.nix
@@ -19,8 +19,11 @@ stdenv.mkDerivation rec {
     hash = "sha256-n4ukGCyIx5G1ITfKSqS6FGJ6dnDBsyxXKSFNi81E4Gg=";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     autoreconfHook
+    guile
     pkg-config
     texinfo
   ];
