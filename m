From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klick: fix cross build
Date: Mon, 13 Jan 2025 15:00:11 +0000
Message-ID: <373479.patch.9647c14b4a3c@nixpkgs.nixlore.dev>
In-Reply-To: <373479@nixpkgs.nixlore.dev>
References: <373479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373479/commits/9647c14b4a3c7cb715229ee26a64bf30a160be51
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kl/klick/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/kl/klick/package.nix b/pkgs/by-name/kl/klick/package.nix
index ead231281a0d..2326a26acf8c 100644
--- a/pkgs/by-name/kl/klick/package.nix
+++ b/pkgs/by-name/kl/klick/package.nix
@@ -25,16 +25,22 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
-    rubberband
     scons
   ];
   buildInputs = [
+    rubberband
     libsamplerate
     libsndfile
     liblo
     libjack2
     boost
   ];
+
+  preBuild = ''
+    substituteInPlace SConstruct \
+      --replace-fail 'pkg-config' "${stdenv.cc.targetPrefix}pkg-config"
+  '';
+
   prefixKey = "PREFIX=";
 
   meta = {
