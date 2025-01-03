From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dtbloader : improve
Date: Fri, 03 Jan 2025 15:52:38 +0000
Message-ID: <370647.patch.10f230556878@nixpkgs.nixlore.dev>
In-Reply-To: <370647@nixpkgs.nixlore.dev>
References: <370647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370647/commits/10f23055687876f14de252001c0e7874b90cadee
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dt/dtbloader/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/dt/dtbloader/package.nix b/pkgs/by-name/dt/dtbloader/package.nix
index e2d559a40637..3ce3551137ac 100644
--- a/pkgs/by-name/dt/dtbloader/package.nix
+++ b/pkgs/by-name/dt/dtbloader/package.nix
@@ -27,9 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
   # Disable hardening which adds incompatible flags like -fPIC
   hardeningDisable = [ "all" ];
 
-  buildPhase = ''
-    make -j$NIX_BUILD_CORES
-  '';
+  enableParallelBuilding = true;
 
   installPhase = ''
     runHook preInstall
@@ -57,6 +55,5 @@ stdenv.mkDerivation (finalAttrs: {
       "aarch64-linux"
     ];
     maintainers = with lib.maintainers; [ liberodark ];
-    mainProgram = "dtbloader.efi";
   };
 })
