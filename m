From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] libsystemtap: Fix cross
Date: Sun, 11 Aug 2024 13:55:41 +0000
Message-ID: <333911.patch.bcd9f660e07c@nixpkgs.nixlore.dev>
In-Reply-To: <333911@nixpkgs.nixlore.dev>
References: <333911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333911/commits/bcd9f660e07ccd56124e392ce41aec998aa60171
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

configure: error: missing elfutils development headers/libraries
(install elfutils-devel, libebl-dev, libdw-dev and/or libebl-devel)
---
 pkgs/development/libraries/libsystemtap/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libsystemtap/default.nix b/pkgs/development/libraries/libsystemtap/default.nix
index 8290cee53a47..e0e5dd6aa0b4 100644
--- a/pkgs/development/libraries/libsystemtap/default.nix
+++ b/pkgs/development/libraries/libsystemtap/default.nix
@@ -16,11 +16,20 @@ stdenv.mkDerivation {
 
   dontBuild = true;
 
-  nativeBuildInputs = [ gettext python3 elfutils ];
+  nativeBuildInputs = [
+    gettext
+    python3
+  ];
+
+  buildInputs = [ elfutils ];
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/include
     cp -r includes/* $out/include/
+
+    runHook postInstall
   '';
 
   meta = with lib; {
