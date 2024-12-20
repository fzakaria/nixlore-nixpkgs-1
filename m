From: "Maj Fontana" <maj.fontana@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] welle-io: enable FLAC support
Date: Fri, 20 Dec 2024 14:08:14 +0000
Message-ID: <366832.patch.44cdb6bca76d@nixpkgs.nixlore.dev>
In-Reply-To: <366832@nixpkgs.nixlore.dev>
References: <366832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366832/commits/44cdb6bca76de00a0fc9c84b73e85a75cf6fac75
X-GitHub-Login: MajFontana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/welle-io/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/radio/welle-io/default.nix b/pkgs/applications/radio/welle-io/default.nix
index 5a4ce6a9bca1..6f3e82e93022 100644
--- a/pkgs/applications/radio/welle-io/default.nix
+++ b/pkgs/applications/radio/welle-io/default.nix
@@ -17,6 +17,8 @@
   fftwSinglePrec,
   lame,
   mpg123,
+  withFlac ? true,
+  flac,
 }:
 
 stdenv.mkDerivation rec {
@@ -48,12 +50,12 @@ stdenv.mkDerivation rec {
     qt5compat
     rtl-sdr
     soapysdr-with-plugins
-  ];
+  ] ++ lib.optional withFlac flac;
 
   cmakeFlags = [
     "-DRTLSDR=true"
     "-DSOAPYSDR=true"
-  ];
+  ] ++ lib.optional withFlac "-DFLAC=true";
 
   meta = {
     description = "DAB/DAB+ Software Radio";
