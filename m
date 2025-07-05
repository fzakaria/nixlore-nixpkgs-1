From: "aileot" <46470475+aileot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] gibo: use finalAttrs.version
Date: Sat, 05 Jul 2025 09:31:57 +0000
Message-ID: <422670.patch.f45a5eb34d4d@nixpkgs.nixlore.dev>
In-Reply-To: <422670@nixpkgs.nixlore.dev>
References: <422670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422670/commits/f45a5eb34d4d2c1f13a712ac84a402d58d5d245e
X-GitHub-Login: aileot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gibo/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gi/gibo/package.nix b/pkgs/by-name/gi/gibo/package.nix
index ce9bf295c32f..7c94a2561207 100644
--- a/pkgs/by-name/gi/gibo/package.nix
+++ b/pkgs/by-name/gi/gibo/package.nix
@@ -4,14 +4,14 @@
   fetchFromGitHub,
   installShellFiles,
 }:
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "gibo";
   version = "3.0.14";
 
   src = fetchFromGitHub {
     owner = "simonwhitaker";
     repo = "gibo";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     sha256 = "sha256-6w+qhwOHkfKt0hgKO98L6Si0RNJN+CXOOFzGlvxFjcA=";
   };
 
@@ -20,7 +20,7 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/simonwhitaker/gibo/cmd.version=v${version}"
+    "-X github.com/simonwhitaker/gibo/cmd.version=${finalAttrs.version}"
   ];
 
   nativeBuildInputs = [
@@ -36,7 +36,7 @@ buildGoModule rec {
 
   installCheckPhase = ''
     runHook preInstallCheck
-    $out/bin/gibo version | grep -F "${version}"
+    $out/bin/gibo version | grep -F "${finalAttrs.version}"
     runHook postInstallCheck
   '';
 
@@ -47,4 +47,4 @@ buildGoModule rec {
     platforms = lib.platforms.unix;
     mainProgram = "gibo";
   };
-}
+})
