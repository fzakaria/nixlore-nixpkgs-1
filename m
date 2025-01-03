From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dtbloader : improve
Date: Fri, 03 Jan 2025 14:29:20 +0000
Message-ID: <370624.patch.55b430a3f481@nixpkgs.nixlore.dev>
In-Reply-To: <370624@nixpkgs.nixlore.dev>
References: <370624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370624/commits/55b430a3f48173819d6244736657ee0fa964d3b0
X-GitHub-Login: nixpkgs-ci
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
