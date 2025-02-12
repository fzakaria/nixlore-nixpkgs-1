From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] dotnet: add passthru.icu to VMR runtimes
Date: Wed, 12 Feb 2025 15:25:05 +0000
Message-ID: <381484.patch.9daef8fef075@nixpkgs.nixlore.dev>
In-Reply-To: <381484@nixpkgs.nixlore.dev>
References: <381484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381484/commits/9daef8fef075e38d1be163470b43386a8ff6301a
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This matches what's exposed in the binary packages.
---
 pkgs/development/compilers/dotnet/packages.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/compilers/dotnet/packages.nix b/pkgs/development/compilers/dotnet/packages.nix
index a82b5c3f62f0..aca1af07c603 100644
--- a/pkgs/development/compilers/dotnet/packages.nix
+++ b/pkgs/development/compilers/dotnet/packages.nix
@@ -197,6 +197,10 @@ let
       runHook postInstall
     '';
 
+    passthru = {
+      inherit (vmr) icu;
+    };
+
     meta = vmr.meta // {
       mainProgram = "dotnet";
     };
@@ -224,6 +228,10 @@ let
       runHook postInstall
     '';
 
+    passthru = {
+      inherit (vmr) icu;
+    };
+
     meta = vmr.meta // {
       mainProgram = "dotnet";
     };
