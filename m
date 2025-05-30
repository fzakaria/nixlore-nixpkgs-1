From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] thelounge: unpin python311
Date: Fri, 30 May 2025 00:10:15 +0000
Message-ID: <412204.patch.57bb5467500f@nixpkgs.nixlore.dev>
In-Reply-To: <412204@nixpkgs.nixlore.dev>
References: <412204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412204/commits/57bb5467500f96fb16fb1e3af3624d6e34480cd8
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thelounge/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/th/thelounge/package.nix b/pkgs/by-name/th/thelounge/package.nix
index 2c0114da11c1..3e54f1d3c27e 100644
--- a/pkgs/by-name/th/thelounge/package.nix
+++ b/pkgs/by-name/th/thelounge/package.nix
@@ -6,7 +6,7 @@
   nodejs,
   yarn,
   fixup-yarn-lock,
-  python311,
+  python3,
   npmHooks,
   cctools,
   sqlite,
@@ -39,13 +39,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-csVrgsEy9HjSBXxtgNG0hcBrR9COlcadhMQrw6BWPc4=";
   };
 
-  # Distutils was deprecated in 3.10, and removed in 3.12. This build needs it. An alternative could be adding
-  # setuptools, but testing with that and 3.12 still fails.
   nativeBuildInputs = [
     nodejs
     yarn
     fixup-yarn-lock
-    python311
+    python3
+    python3.pkgs.distutils
     npmHooks.npmInstallHook
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ cctools ];
   buildInputs = [ sqlite ];
