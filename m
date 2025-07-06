From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pnpm.fetchDeps: enforce setting `fetcherVersion`
Date: Sun, 06 Jul 2025 17:05:55 +0000
Message-ID: <422975.patch.25f7b297dbae@nixpkgs.nixlore.dev>
In-Reply-To: <422975@nixpkgs.nixlore.dev>
References: <422975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422975/commits/25f7b297dbae34d38ebc0c989d0e550498a60c8a
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pnpm/fetch-deps/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/pnpm/fetch-deps/default.nix b/pkgs/development/tools/pnpm/fetch-deps/default.nix
index 7403548e8792..3d784c5eab9e 100644
--- a/pkgs/development/tools/pnpm/fetch-deps/default.nix
+++ b/pkgs/development/tools/pnpm/fetch-deps/default.nix
@@ -22,7 +22,7 @@ in
       pnpmWorkspaces ? [ ],
       prePnpmInstall ? "",
       pnpmInstallFlags ? [ ],
-      fetcherVersion ? 1,
+      fetcherVersion ? null,
       ...
     }@args:
     let
@@ -46,6 +46,10 @@ in
       "pnpm.fetchDeps: `pnpmWorkspace` is no longer supported, please migrate to `pnpmWorkspaces`."
     ) true;
 
+    assert (lib.throwIf (fetcherVersion == null)
+      "pnpm.fetchDeps: `fetcherVersion` is not set, see https://nixos.org/manual/nixpkgs/stable/#javascript-pnpm-fetcherVersion."
+    ) true;
+
     stdenvNoCC.mkDerivation (
       finalAttrs:
       (
