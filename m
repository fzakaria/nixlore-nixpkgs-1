From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] slepc: add __darwinAllowLocalNetworking = true to support mpiCheck
Date: Sun, 20 Apr 2025 16:28:29 +0000
Message-ID: <400357.patch.093a616a749f@nixpkgs.nixlore.dev>
In-Reply-To: <400357@nixpkgs.nixlore.dev>
References: <400357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400357/commits/093a616a749f8a69ac29537dd775e6c0470c9c0e
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slepc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sl/slepc/package.nix b/pkgs/by-name/sl/slepc/package.nix
index 42add99600f3..c45ce6b525d5 100644
--- a/pkgs/by-name/sl/slepc/package.nix
+++ b/pkgs/by-name/sl/slepc/package.nix
@@ -75,6 +75,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   installTargets = [ (if withExamples then "install" else "install-lib") ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeInstallCheckInputs =
     [
       mpiCheckPhaseHook
