From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] gnuradio3_8Packages.ais: mark as broken on Darwin
Date: Sat, 27 Jul 2024 18:07:12 +0000
Message-ID: <330477.patch.06823daf5370@nixpkgs.nixlore.dev>
In-Reply-To: <330477@nixpkgs.nixlore.dev>
References: <330477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330477/commits/06823daf53703a307b40dc96888d5e3d5e267702
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/gnuradio-modules/ais/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/gnuradio-modules/ais/default.nix b/pkgs/development/gnuradio-modules/ais/default.nix
index 8155f39ee689..66a6e82fff8b 100644
--- a/pkgs/development/gnuradio-modules/ais/default.nix
+++ b/pkgs/development/gnuradio-modules/ais/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , mkDerivation
 , fetchFromGitHub
 , cmake
@@ -57,6 +58,9 @@ mkDerivation rec {
     homepage = "https://github.com/bistromath/gr-ais";
     license = licenses.gpl3Plus;
     platforms = platforms.unix;
+    # rpcserver_aggregator.h:111:54: error: no template named 'unary_function'
+    # in namespace 'std'; did you mean '__unary_function'?
+    broken = stdenv.isDarwin;
     maintainers = with maintainers; [ mog ];
   };
 }
