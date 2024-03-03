From: "binarycat" <binarycat@envs.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] srgn: unit tests fixed upstream, upgrade to new commit
Date: Sun, 03 Mar 2024 19:54:43 +0000
Message-ID: <293076.patch.449715139964@nixpkgs.nixlore.dev>
In-Reply-To: <293076@nixpkgs.nixlore.dev>
References: <293076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293076/commits/4497151399648294173d79c77776517843b75c8e
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sr/srgn/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/sr/srgn/package.nix b/pkgs/by-name/sr/srgn/package.nix
index d7eac8a39ecc..781b132d8cde 100644
--- a/pkgs/by-name/sr/srgn/package.nix
+++ b/pkgs/by-name/sr/srgn/package.nix
@@ -4,19 +4,17 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "srgn";
-  version = "0.10.2";
+  # the latest versioned release has broken unit tests, so we use the latest commit instead
+  version = "0.10.2-unstable-2024-02-04";
 
   src = fetchFromGitHub {
     owner = "alexpovel";
     repo = "srgn";
-    rev = "srgn-v${version}";
-    hash = "sha256-szOknySy7P/ZYVCJceg4eQtOf3wshQR2zHWqhqcvpNA=";
+    rev = "9df9fe772df140c2cd0f3c8311c1e12c210838de";
+    hash = "sha256-qUkuE0Tws7pl0Hd9Dsi6+V74ErCv+BwdvTdCbvAjgIc=";
   };
 
-  cargoHash = "sha256-vGBe0yZP+FwGDY9JTV4rP6ESmPerzYg27g7+9SNDOAw=";
-
-  # currently, the tests try to run `git restore`, which fails.
-  doCheck = false;
+  cargoHash = "sha256-B0epxhyPoImoclQRQHVgKPxnEdb8ER2mjJgse7FtgqU=";
 
   meta = with lib; {
     description = "A code surgeon for precise text and code transplantation.";
