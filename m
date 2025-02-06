From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tpm2-tss: disable tests for static builds
Date: Thu, 06 Feb 2025 11:10:19 +0000
Message-ID: <379806.patch.212aaa22fbe6@nixpkgs.nixlore.dev>
In-Reply-To: <379806@nixpkgs.nixlore.dev>
References: <379806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379806/commits/212aaa22fbe6e003c91ebb4d61666f17c8bcaa0a
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/tpm2-tss/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/tpm2-tss/default.nix b/pkgs/development/libraries/tpm2-tss/default.nix
index 11ffdc374d64..b8b68919c807 100644
--- a/pkgs/development/libraries/tpm2-tss/default.nix
+++ b/pkgs/development/libraries/tpm2-tss/default.nix
@@ -147,7 +147,10 @@ stdenv.mkDerivation rec {
 
   doCheck = false;
   doInstallCheck =
-    stdenv.buildPlatform.canExecute stdenv.hostPlatform && !stdenv.hostPlatform.isDarwin;
+    stdenv.buildPlatform.canExecute stdenv.hostPlatform
+    && !stdenv.hostPlatform.isDarwin
+    # Tests rely on mocking, which can't work with static libs.
+    && !stdenv.hostPlatform.isStatic;
   # Since we rewrote the load path in the dynamic loader for the TCTI
   # The various tcti implementation should be placed in their target directory
   # before we could run tests, so we make turn checkPhase into installCheckPhase
