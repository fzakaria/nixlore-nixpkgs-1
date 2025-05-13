From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/34] git-dive: use `finalAttrs` pattern
Date: Tue, 13 May 2025 06:13:51 +0000
Message-ID: <406679.patch.5154a57225ab@nixpkgs.nixlore.dev>
In-Reply-To: <406679@nixpkgs.nixlore.dev>
References: <406679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406679/commits/5154a57225abccc09eb3413d7ad81eeebfa214e3
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-dive/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gi/git-dive/package.nix b/pkgs/by-name/gi/git-dive/package.nix
index d60b98cf47f3..6ef4f938e45f 100644
--- a/pkgs/by-name/gi/git-dive/package.nix
+++ b/pkgs/by-name/gi/git-dive/package.nix
@@ -10,14 +10,14 @@
   gitSetupHook,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "git-dive";
   version = "0.1.6";
 
   src = fetchFromGitHub {
     owner = "gitext-rs";
     repo = "git-dive";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-sy2qNFn8JLE173HVWfFXBx21jcx4kpFMwi9a0m38lso=";
   };
 
@@ -55,7 +55,7 @@ rustPlatform.buildRustPackage rec {
   meta = with lib; {
     description = "Dive into a file's history to find root cause";
     homepage = "https://github.com/gitext-rs/git-dive";
-    changelog = "https://github.com/gitext-rs/git-dive/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/gitext-rs/git-dive/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = with licenses; [
       asl20
       mit
@@ -63,4 +63,4 @@ rustPlatform.buildRustPackage rec {
     maintainers = with maintainers; [ figsoda ];
     mainProgram = "git-dive";
   };
-}
+})
