From: =?utf-8?q?=E8=8E=AF=E5=87=9B?= <1348292515a@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waylyrics: 0.3.16 -> 0.3.20
Date: Thu, 12 Dec 2024 15:29:28 +0000
Message-ID: <364626.patch.283ad01fcd9f@nixpkgs.nixlore.dev>
In-Reply-To: <364626@nixpkgs.nixlore.dev>
References: <364626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364626/commits/283ad01fcd9f2741a84ba487e233e25c0f86200f
X-GitHub-Login: mokurin000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waylyrics/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/waylyrics/package.nix b/pkgs/by-name/wa/waylyrics/package.nix
index d7d6bad52b10..5cb339592e66 100644
--- a/pkgs/by-name/wa/waylyrics/package.nix
+++ b/pkgs/by-name/wa/waylyrics/package.nix
@@ -10,16 +10,18 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "waylyrics";
-  version = "0.3.16";
+  version = "0.3.20";
 
   src = fetchFromGitHub {
     owner = "waylyrics";
     repo = "waylyrics";
     rev = "v${version}";
-    hash = "sha256-/hwx4fe1yjfsLYxsQkUMXrqWhAgp/VJ74N1eSiXuJ54=";
+    hash = "sha256-NDdZH33tkY+TgDLkT7r+M9uHCeE9/NRQgVZhJ7EuxEc=";
   };
 
-  cargoHash = "sha256-Os7djeTDChNWXWbmDuJWJnf7E+U/V14Jg4cLOMAKhu4=";
+  useFetchCargoVendor = true;
+
+  cargoHash = "sha256-dTyUPLwDcT2b3Kw4Q7/DyX6YfFcaOeDq6CCUpG9QUQQ=";
 
   nativeBuildInputs = [
     pkg-config
@@ -31,6 +33,8 @@ rustPlatform.buildRustPackage rec {
   ];
 
   checkFlags = [
+    "--skip=tests::lrclib_lyric::get_lrclib_lyric" # Requires network access
+    "--skip=tests::lrclib_lyric::search_lrclib_lyric" # Requires network access
     "--skip=tests::netease_lyric::get_netease_lyric" # Requires network access
   ];
 
