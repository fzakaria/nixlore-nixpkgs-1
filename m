From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix: Fix doCheck = false
Date: Tue, 22 Apr 2025 11:56:00 +0000
Message-ID: <400826.patch.eff423662086@nixpkgs.nixlore.dev>
In-Reply-To: <400826@nixpkgs.nixlore.dev>
References: <400826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400826/commits/eff423662086cafdf0dc7abfef7bf12981696deb
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/common-meson.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/common-meson.nix b/pkgs/tools/package-management/nix/common-meson.nix
index 2639da6b8eca..d9f1c8492036 100644
--- a/pkgs/tools/package-management/nix/common-meson.nix
+++ b/pkgs/tools/package-management/nix/common-meson.nix
@@ -199,7 +199,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   mesonFlags =
     [
-      (lib.mesonBool "unit-tests" (stdenv.buildPlatform.canExecute stdenv.hostPlatform))
+      (lib.mesonBool "unit-tests" finalAttrs.finalPackage.doCheck)
       (lib.mesonBool "bindings" false)
       (lib.mesonOption "libstore:store-dir" storeDir)
       (lib.mesonOption "libstore:localstatedir" stateDir)
