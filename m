From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] pdf2djvu: use C++20
Date: Fri, 09 May 2025 16:40:54 +0000
Message-ID: <405646.patch.0cb6153bf566@nixpkgs.nixlore.dev>
In-Reply-To: <405646@nixpkgs.nixlore.dev>
References: <405646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405646/commits/0cb6153bf5660f7f6fc8f4fd770cb03cbef2c5de
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required by Poppler
---
 pkgs/by-name/pd/pdf2djvu/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pd/pdf2djvu/package.nix b/pkgs/by-name/pd/pdf2djvu/package.nix
index e92663ad2239..2d617b6664f6 100644
--- a/pkgs/by-name/pd/pdf2djvu/package.nix
+++ b/pkgs/by-name/pd/pdf2djvu/package.nix
@@ -56,9 +56,8 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  # Required by Poppler on darwin
-  # https://github.com/jwilk/pdf2djvu/commit/373e065faf2f0d868a3700788d20a96e9528bb12
-  CXXFLAGS = "-std=c++17";
+  # Required by Poppler
+  CXXFLAGS = "-std=c++20";
 
   meta = with lib; {
     description = "Creates djvu files from PDF files";
