From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libdivsufsort: enable 64-Bit mode
Date: Wed, 27 Nov 2024 13:22:40 +0000
Message-ID: <359576.patch.860855c3b5c0@nixpkgs.nixlore.dev>
In-Reply-To: <359576@nixpkgs.nixlore.dev>
References: <359576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359576/commits/860855c3b5c0c52337a50c9c46e3e17246958415
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/by-name/li/libdivsufsort/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libdivsufsort/package.nix b/pkgs/by-name/li/libdivsufsort/package.nix
index f2a2dae5f816..9cce02bc08ee 100644
--- a/pkgs/by-name/li/libdivsufsort/package.nix
+++ b/pkgs/by-name/li/libdivsufsort/package.nix
@@ -11,6 +11,10 @@ stdenv.mkDerivation rec {
     hash = "sha256-4p+L1bq9SBgWSHXx+WYWAe60V2g1AN+zlJvC+F367Tk=";
   };
 
+  cmakeFlags = [
+    "-DBUILD_DIVSUFSORT64=YES"
+  ];
+
   nativeBuildInputs = [ cmake ];
 
   meta = {
