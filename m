From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nickel: cleanup
Date: Mon, 03 Mar 2025 15:43:51 +0000
Message-ID: <386758.patch.ecd63ea23fdc@nixpkgs.nixlore.dev>
In-Reply-To: <386758@nixpkgs.nixlore.dev>
References: <386758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386758/commits/ecd63ea23fdc7ca1a315f47e0f33c7182b6f43f0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nickel/package.nix | 38 ++++++++++++++++++------------
 1 file changed, 23 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ni/nickel/package.nix b/pkgs/by-name/ni/nickel/package.nix
index a59749ea4386..ec3934409d3e 100644
--- a/pkgs/by-name/ni/nickel/package.nix
+++ b/pkgs/by-name/ni/nickel/package.nix
@@ -3,17 +3,18 @@
   rustPlatform,
   fetchFromGitHub,
   python3,
+  versionCheckHook,
   nix-update-script,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nickel";
   version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "tweag";
     repo = "nickel";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-CnEGC4SnLRfAPl3WTv83xertH2ulG5onseZpq3vxfwc=";
   };
 
@@ -41,16 +42,10 @@ rustPlatform.buildRustPackage rec {
   # dependency with that name, but that dependency uses the "dep:" syntax in
   # the features table, so it does not have an implicit feature with that name.
   preBuild = ''
-    sed -i 's/dep:comrak/comrak/' core/Cargo.toml
+    substituteInPlace core/Cargo.toml \
+      --replace-fail "dep:comrak" "comrak"
   '';
 
-  postInstall = ''
-    mkdir -p $nls/bin
-    mv $out/bin/nls $nls/bin/nls
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
   checkFlags = [
     # https://github.com/tweag/nickel/blob/1.10.0/git/tests/main.rs#L60
     # fails because src is not a git repo
@@ -58,7 +53,20 @@ rustPlatform.buildRustPackage rec {
     "--skip=fetch_targets"
   ];
 
-  meta = with lib; {
+  postInstall = ''
+    mkdir -p $nls/bin
+    mv $out/bin/nls $nls/bin/nls
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = [ "--version" ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
     homepage = "https://nickel-lang.org/";
     description = "Better configuration for less";
     longDescription = ''
@@ -69,12 +77,12 @@ rustPlatform.buildRustPackage rec {
       that are then fed to another system. It is designed to have a simple,
       well-understood core: it is in essence JSON with functions.
     '';
-    changelog = "https://github.com/tweag/nickel/blob/${version}/RELEASES.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [
+    changelog = "https://github.com/tweag/nickel/blob/${finalAttrs.version}/RELEASES.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
       felschr
       matthiasbeyer
     ];
     mainProgram = "nickel";
   };
-}
+})
