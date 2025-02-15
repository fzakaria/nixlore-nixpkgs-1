From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] stress: remove `with lib` from meta
Date: Sat, 15 Feb 2025 20:30:23 +0000
Message-ID: <382409.patch.d93057e49f2b@nixpkgs.nixlore.dev>
In-Reply-To: <382409@nixpkgs.nixlore.dev>
References: <382409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382409/commits/d93057e49f2b7fcb65681edf90b851ba87d3423a
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stress/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stress/package.nix b/pkgs/by-name/st/stress/package.nix
index 0c89c2522720..ff4f75e071fe 100644
--- a/pkgs/by-name/st/stress/package.nix
+++ b/pkgs/by-name/st/stress/package.nix
@@ -18,10 +18,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ autoreconfHook ];
 
-  meta = with lib; {
+  meta = {
     description = "Simple workload generator for POSIX systems. It imposes a configurable amount of CPU, memory, I/O, and disk stress on the system";
-    license = licenses.gpl2Plus;
-    platforms = platforms.unix;
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
     mainProgram = "stress";
   };
 })
