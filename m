From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] scarab: explicit `rev` and `pname` in `fetchFromGitHub`, migrate to hash
Date: Thu, 05 Dec 2024 14:05:45 +0000
Message-ID: <362089.patch.abad4bc3c9a7@nixpkgs.nixlore.dev>
In-Reply-To: <362089@nixpkgs.nixlore.dev>
References: <362089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362089/commits/abad4bc3c9a7716fa17a2188b6c53cc9ad446bd9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 73f99fe4ca11ace041ad0ffd104e75118abc116e)
---
 pkgs/by-name/sc/scarab/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/scarab/package.nix b/pkgs/by-name/sc/scarab/package.nix
index 7a68681a7f4f..58aea58e3e03 100644
--- a/pkgs/by-name/sc/scarab/package.nix
+++ b/pkgs/by-name/sc/scarab/package.nix
@@ -15,9 +15,9 @@ buildDotnetModule rec {
 
   src = fetchFromGitHub {
     owner = "fifty-six";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-z1hmMrfeoYyjVEPPjWvUfKUKsOS7UsocSWMYrFY+/kI=";
+    repo = "scarab";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-z1hmMrfeoYyjVEPPjWvUfKUKsOS7UsocSWMYrFY+/kI=";
   };
 
   dotnet-sdk = dotnetCorePackages.sdk_8_0;
