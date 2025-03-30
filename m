From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] libreoffice: relax disallowedRequistes to disallowedReferences
Date: Sun, 30 Mar 2025 13:18:52 +0000
Message-ID: <394607.patch.29ff29542a68@nixpkgs.nixlore.dev>
In-Reply-To: <394607@nixpkgs.nixlore.dev>
References: <394607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394607/commits/29ff29542a6873b6ae473f9da83c17586ef9f4b3
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/libreoffice/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
index 356a46d5ca81..937ea96a1905 100644
--- a/pkgs/applications/office/libreoffice/default.nix
+++ b/pkgs/applications/office/libreoffice/default.nix
@@ -748,7 +748,7 @@ stdenv.mkDerivation (finalAttrs: {
   # (see above), make sure these don't leak again by accident.
   # FIXME: disabled for kdeIntegration builds because the weird symlinkJoin setup
   # leaks all the -dev dependencies :(
-  disallowedRequisites = lib.optionals (!kdeIntegration) (
+  disallowedReferences = lib.optionals (!kdeIntegration) (
     lib.concatMap (x: lib.optional (x ? dev) x.dev) finalAttrs.buildInputs
   );
 
