From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "nixStatic: mark as broken on darwin (#357185)"
Date: Tue, 19 Nov 2024 16:03:37 +0000
Message-ID: <357317.patch.bb39e6871437@nixpkgs.nixlore.dev>
In-Reply-To: <357317@nixpkgs.nixlore.dev>
References: <357317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357317/commits/bb39e687143797692c31320b43f6f692d2e2bcf7
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is no longer necessary now that `libarchive` has been fixed.

This reverts commit 0705964c881cea8896474610188905ba41b59b08.

(cherry picked from commit 36a7b78f7c30b1ef522bcb4899092d57c967055e)
---
 pkgs/tools/package-management/nix/common.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
index 0b2411b9cdca..5c913f681275 100644
--- a/pkgs/tools/package-management/nix/common.nix
+++ b/pkgs/tools/package-management/nix/common.nix
@@ -317,8 +317,6 @@ self = stdenv.mkDerivation {
     license = licenses.lgpl21Plus;
     inherit maintainers;
     platforms = platforms.unix;
-    # Requires refactorings in nixpkgs: https://github.com/NixOS/nixpkgs/pull/356983
-    broken = stdenv.hostPlatform.isDarwin && enableStatic;
     outputsToInstall = [ "out" ] ++ optional enableDocumentation "man";
     mainProgram = "nix";
     knownVulnerabilities = lib.optional (!builtins.elem (lib.versions.majorMinor version) unaffectedByFodSandboxEscape && !atLeast221) "CVE-2024-27297";
