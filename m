From: "Marc Scholten" <marc@digitallyinduced.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.minio-hs: use latest master, support crypto-connection >= 0.4.0
Date: Sun, 19 Jan 2025 19:25:20 +0000
Message-ID: <375135.patch.eff48dc8936f@nixpkgs.nixlore.dev>
In-Reply-To: <375135@nixpkgs.nixlore.dev>
References: <375135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375135/commits/eff48dc8936f2340c790f4db9d02b52ce783efd5
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 67b6d4ed1dc2..8a800e027951 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2385,6 +2385,11 @@ self: super: {
         url = "https://github.com/minio/minio-hs/commit/786cf1881f0b62b7539e63547e76afc3c1ade36a.patch";
         sha256 = "sha256-zw0/jhKzShpqV1sUyxWTl73sQOzm6kA/yQOZ9n0L1Ag";
       })
+      (pkgs.fetchpatch {
+        name = "compatibility-with-crypton-connection-0-4-0.patch";
+        url = "https://github.com/minio/minio-hs/commit/e2169892a5fea444aaf9e551243da811003d3188.patch";
+        sha256 = "sha256-hWphiArv7gZWiDewLHDeU4RASGOE9Z1liahTmAGQIgQ=";
+      })
     ];
   }) (super.minio-hs.override { connection = self.crypton-connection; });
 
