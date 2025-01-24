From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] envision-unwrapped: correct versionCheckHook use
Date: Fri, 24 Jan 2025 01:18:30 +0000
Message-ID: <376275.patch.0de44d11428f@nixpkgs.nixlore.dev>
In-Reply-To: <376275@nixpkgs.nixlore.dev>
References: <376275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376275/commits/0de44d11428f73b05897146bbe74828c9ed100b2
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/envision-unwrapped/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/en/envision-unwrapped/package.nix b/pkgs/by-name/en/envision-unwrapped/package.nix
index de64e6eb852e..7260bf80d51e 100644
--- a/pkgs/by-name/en/envision-unwrapped/package.nix
+++ b/pkgs/by-name/en/envision-unwrapped/package.nix
@@ -67,7 +67,6 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     rustPlatform.cargoSetupHook
     rustc
-    versionCheckHook
     wrapGAppsHook4
   ];
 
@@ -87,6 +86,14 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ];
 
+  # FIXME: error when running `env -i envision`:
+  # "HOME env var not defined: NotPresent"
+  doInstallCheck = false;
+  versionCheckProgram = "${placeholder "out"}/bin/envision";
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
   postInstall = ''
     wrapProgram $out/bin/envision \
       --prefix PATH : "${lib.makeBinPath [ gdb ]}"
