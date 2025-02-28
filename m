From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] dotnet: add passthru.icu to VMR runtimes
Date: Fri, 28 Feb 2025 01:55:48 +0000
Message-ID: <385695.patch.f90a4d567f0a@nixpkgs.nixlore.dev>
In-Reply-To: <385695@nixpkgs.nixlore.dev>
References: <385695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385695/commits/f90a4d567f0a45cbacd0e4548835047467494ff5
X-GitHub-Login: c4lliope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This matches what's exposed in the binary packages.

(cherry picked from commit 9daef8fef075e38d1be163470b43386a8ff6301a)
---
 pkgs/development/compilers/dotnet/packages.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/compilers/dotnet/packages.nix b/pkgs/development/compilers/dotnet/packages.nix
index e8819a14611c..716721bdebe3 100644
--- a/pkgs/development/compilers/dotnet/packages.nix
+++ b/pkgs/development/compilers/dotnet/packages.nix
@@ -188,6 +188,10 @@ let
       runHook postInstall
     '';
 
+    passthru = {
+      inherit (vmr) icu;
+    };
+
     meta = vmr.meta // {
       mainProgram = "dotnet";
     };
@@ -215,6 +219,10 @@ let
       runHook postInstall
     '';
 
+    passthru = {
+      inherit (vmr) icu;
+    };
+
     meta = vmr.meta // {
       mainProgram = "dotnet";
     };
