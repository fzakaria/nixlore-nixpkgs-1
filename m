From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] smartmontools: build with systemdLibs on linux
Date: Mon, 16 Sep 2024 21:36:28 +0000
Message-ID: <342407.patch.d447b5366ebd@nixpkgs.nixlore.dev>
In-Reply-To: <342407@nixpkgs.nixlore.dev>
References: <342407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342407/commits/d447b5366ebdcc48c206e031befdd13c50f1a0ca
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/smartmontools/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/system/smartmontools/default.nix b/pkgs/tools/system/smartmontools/default.nix
index 55ec05d2a9a7..7394fb7e59e7 100644
--- a/pkgs/tools/system/smartmontools/default.nix
+++ b/pkgs/tools/system/smartmontools/default.nix
@@ -6,6 +6,7 @@
 , gnused
 , hostname
 , mailutils
+, systemdLibs
 , IOKit
 , ApplicationServices
 }:
@@ -45,7 +46,8 @@ stdenv.mkDerivation rec {
   ];
 
   nativeBuildInputs = [ autoreconfHook ];
-  buildInputs = lib.optionals stdenv.isDarwin [ IOKit ApplicationServices ];
+  buildInputs = lib.optionals stdenv.isLinux [ systemdLibs ]
+    ++ lib.optionals stdenv.isDarwin [ IOKit ApplicationServices ];
   enableParallelBuilding = true;
 
   meta = with lib; {
