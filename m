From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xylib: fix cross / strictDeps build
Date: Fri, 03 Jan 2025 14:19:15 +0000
Message-ID: <370617.patch.e7008f03e78b@nixpkgs.nixlore.dev>
In-Reply-To: <370617@nixpkgs.nixlore.dev>
References: <370617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370617/commits/e7008f03e78b7a68fc402e1abe0d4d632c465b95
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xy/xylib/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/xy/xylib/package.nix b/pkgs/by-name/xy/xylib/package.nix
index 50ac7586546a..7c6778021397 100644
--- a/pkgs/by-name/xy/xylib/package.nix
+++ b/pkgs/by-name/xy/xylib/package.nix
@@ -24,6 +24,10 @@ stdenv.mkDerivation rec {
     wxGTK32
   ];
 
+  configureFlags = [
+    "--with-wx-config=${lib.getExe' (lib.getDev wxGTK32) "wx-config"}"
+  ];
+
   meta = with lib; {
     description = "Portable library for reading files that contain x-y data from powder diffraction, spectroscopy and other experimental methods";
     license = licenses.lgpl21;
