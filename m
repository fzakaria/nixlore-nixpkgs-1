From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skawarePackages.buildPackage: make sha256 optional
Date: Mon, 06 Nov 2023 15:01:36 +0000
Message-ID: <265862.patch.889c2585fc64@nixpkgs.nixlore.dev>
In-Reply-To: <265862@nixpkgs.nixlore.dev>
References: <265862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265862/commits/889c2585fc64d26701f0a20a73ecd5014bcc836f
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fall back to fakeSha256 if unspecified, like many other fetcher
functions now do, to streamline packages / new updates.
---
 pkgs/development/skaware-packages/build-skaware-package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/skaware-packages/build-skaware-package.nix b/pkgs/development/skaware-packages/build-skaware-package.nix
index 3ae9b7ce8aac..24a1465e690a 100644
--- a/pkgs/development/skaware-packages/build-skaware-package.nix
+++ b/pkgs/development/skaware-packages/build-skaware-package.nix
@@ -5,7 +5,7 @@
   # : string
 , version
   # : string
-, sha256
+, sha256 ? lib.fakeSha256
   # : string
 , description
   # : list Platform
