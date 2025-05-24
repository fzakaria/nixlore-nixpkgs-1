From: "Ilia" <istudyatuni@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typst: set version explicitly
Date: Sat, 24 May 2025 08:17:15 +0000
Message-ID: <410441.patch.7a7dad344b2a@nixpkgs.nixlore.dev>
In-Reply-To: <410441@nixpkgs.nixlore.dev>
References: <410441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410441/commits/7a7dad344b2aa54c648b493707d6844e11f61cc7
X-GitHub-Login: istudyatuni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typst/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ty/typst/package.nix b/pkgs/by-name/ty/typst/package.nix
index 7efdd3424d2d..eda1ea51344f 100644
--- a/pkgs/by-name/ty/typst/package.nix
+++ b/pkgs/by-name/ty/typst/package.nix
@@ -36,6 +36,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   env = {
     GEN_ARTIFACTS = "artifacts";
     OPENSSL_NO_VENDOR = true;
+    # to not have "unknown hash" in help output
+    TYPST_VERSION = finalAttrs.version;
   };
 
   # Fix for "Found argument '--test-threads' which wasn't expected, or isn't valid in this context"
