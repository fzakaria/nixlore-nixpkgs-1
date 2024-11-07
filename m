From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] identity: run checks
Date: Thu, 07 Nov 2024 20:58:15 +0000
Message-ID: <354325.patch.e0784fad5f82@nixpkgs.nixlore.dev>
In-Reply-To: <354325@nixpkgs.nixlore.dev>
References: <354325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354325/commits/e0784fad5f822b4665c26b8e4eeadf29f57fb9aa
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/id/identity/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/id/identity/package.nix b/pkgs/by-name/id/identity/package.nix
index 6b6d90647d56..b34219b9a851 100644
--- a/pkgs/by-name/id/identity/package.nix
+++ b/pkgs/by-name/id/identity/package.nix
@@ -48,6 +48,7 @@ stdenv.mkDerivation rec {
     ninja
     pkg-config
     rustc
+    rustPlatform.cargoCheckHook
     rustPlatform.cargoSetupHook
     wrapGAppsHook4
   ];
@@ -66,6 +67,20 @@ stdenv.mkDerivation rec {
     libseccomp
   ];
 
+  mesonBuildType = "release";
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  cargoCheckType = if (finalAttrs.mesonBuildType != "debug") then "release" else "debug";
+
+  checkPhase = ''
+    runHook preCheck
+
+    cargoCheckHook
+    mesonCheckPhase
+
+    runHook postCheck
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
