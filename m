From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] kryptor: add version checking
Date: Tue, 10 Dec 2024 13:25:13 +0000
Message-ID: <363917.patch.558997a97855@nixpkgs.nixlore.dev>
In-Reply-To: <363917@nixpkgs.nixlore.dev>
References: <363917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363917/commits/558997a97855bf660ac2e00f88987b2b0081982d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1f93aee30f4d5cb9b708a2b211a454f3487ce5c1)
---
 pkgs/by-name/kr/kryptor/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/kr/kryptor/package.nix b/pkgs/by-name/kr/kryptor/package.nix
index f8776e5f54f9..798bae1b4b45 100644
--- a/pkgs/by-name/kr/kryptor/package.nix
+++ b/pkgs/by-name/kr/kryptor/package.nix
@@ -3,6 +3,7 @@
   buildDotnetModule,
   fetchFromGitHub,
   dotnetCorePackages,
+  versionCheckHook,
 }:
 
 buildDotnetModule rec {
@@ -24,6 +25,9 @@ buildDotnetModule rec {
 
   dotnetFlags = [ "-p:TargetFramework=net8.0" ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   passthru = {
     updateScript = ./update.sh;
   };
