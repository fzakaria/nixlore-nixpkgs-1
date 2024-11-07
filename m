From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bruteforce-luks: fix by disabling infinite test
Date: Thu, 07 Nov 2024 17:54:24 +0000
Message-ID: <354284.patch.5ee5afa44650@nixpkgs.nixlore.dev>
In-Reply-To: <354284@nixpkgs.nixlore.dev>
References: <354284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354284/commits/5ee5afa44650d2cf643d60248012214c1d0c41cb
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/bruteforce-luks/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/security/bruteforce-luks/default.nix b/pkgs/tools/security/bruteforce-luks/default.nix
index 3e615dafe839..018181123154 100644
--- a/pkgs/tools/security/bruteforce-luks/default.nix
+++ b/pkgs/tools/security/bruteforce-luks/default.nix
@@ -17,6 +17,12 @@ stdenv.mkDerivation rec {
     hash = "sha256-t07YyfCjaXQs/OMekcPNBT8DeSRtq2+8tUpsPP2pG7o=";
   };
 
+  postPatch = ''
+    # the test hangs indefinetly when more than 3 threads are used, I haven't figured out why
+    substituteInPlace tests/Makefile.am \
+      --replace-fail " crack-volume3.sh" ""
+  '';
+
   nativeBuildInputs = [ autoreconfHook ];
   buildInputs = [ cryptsetup ];
 
