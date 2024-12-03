From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] podman-desktop: attempt to fix nixpkgs-review failure in x86_64-linux
Date: Tue, 03 Dec 2024 14:01:03 +0000
Message-ID: <361460.patch.83e92ed67a51@nixpkgs.nixlore.dev>
In-Reply-To: <361460@nixpkgs.nixlore.dev>
References: <361460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361460/commits/83e92ed67a518a06f8bcfd0d731ffc06342aa25f
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can not reproduce in my device, however github hosted ubuntu-24.04 runner always returns different hash for fetchDeps
---
 .../virtualization/podman-desktop/default.nix        | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/virtualization/podman-desktop/default.nix b/pkgs/applications/virtualization/podman-desktop/default.nix
index e257d5669703..56c02d02486d 100644
--- a/pkgs/applications/virtualization/podman-desktop/default.nix
+++ b/pkgs/applications/virtualization/podman-desktop/default.nix
@@ -20,12 +20,16 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "containers";
     repo = "podman-desktop";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-pewLcukPTXijEP11i2ah8F17N3Rav8UyHrpCu9fUScg=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pewLcukPTXijEP11i2ah8F17N3Rav8UyHrpCu9fUScg=";
   };
 
+  prePnpmInstall = ''
+    pnpm config set dedupe-peer-dependants false
+  '';
+
   pnpmDeps = pnpm_9.fetchDeps {
-    inherit (finalAttrs) pname version src patches;
+    inherit (finalAttrs) pname version src patches prePnpmInstall;
     hash = "sha256-EzkAcd84JEBq6eDkh9XCGfCyeo5r2vpZSIvb2hqpsBU=";
   };
 
@@ -41,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail '(process as any).resourcesPath' "'$out/share/lib/podman-desktop/resources'"
   '';
 
-  ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
 
   nativeBuildInputs = [
     makeWrapper nodejs pnpm_9.configHook
