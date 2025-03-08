From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] iwe: use `finalAttrs`
Date: Sat, 08 Mar 2025 01:19:16 +0000
Message-ID: <388105.patch.c072c26e6375@nixpkgs.nixlore.dev>
In-Reply-To: <388105@nixpkgs.nixlore.dev>
References: <388105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388105/commits/c072c26e6375c7d1489a8e45c4578a1ed27ce294
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/iw/iwe/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/iw/iwe/package.nix b/pkgs/by-name/iw/iwe/package.nix
index 57e377a17404..db1b43c5ef0c 100644
--- a/pkgs/by-name/iw/iwe/package.nix
+++ b/pkgs/by-name/iw/iwe/package.nix
@@ -5,14 +5,14 @@
   versionCheckHook,
   nix-update-script,
 }:
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "iwe";
   version = "0.0.17";
 
   src = fetchFromGitHub {
     owner = "iwe-org";
     repo = "iwe";
-    tag = "iwe-v${version}";
+    tag = "iwe-v${finalAttrs.version}";
     hash = "sha256-eE84KzYJTJ39UDQt3VZpSIba/P+7VFR9K6+MSMlg0Wc=";
   };
 
@@ -37,4 +37,4 @@ rustPlatform.buildRustPackage rec {
     maintainers = with lib.maintainers; [ phrmendes ];
     mainProgram = "iwe";
   };
-}
+})
