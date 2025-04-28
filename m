From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnet-sdk: limit code signing to osx targets
Date: Mon, 28 Apr 2025 22:45:32 +0000
Message-ID: <402669.patch.e08d897a3ddd@nixpkgs.nixlore.dev>
In-Reply-To: <402669@nixpkgs.nixlore.dev>
References: <402669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402669/commits/e08d897a3ddd19d407db8077c68bf400d6152059
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This stops the SDK from trying to sign executables for other platforms.

Fixes: #400862
(cherry picked from commit 289fe2c0aabf9a578cf4eb7819edf43d68e23d5b)
---
 pkgs/development/compilers/dotnet/sign-apphost.proj | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/sign-apphost.proj b/pkgs/development/compilers/dotnet/sign-apphost.proj
index e401739bdd70..ee7e86248330 100644
--- a/pkgs/development/compilers/dotnet/sign-apphost.proj
+++ b/pkgs/development/compilers/dotnet/sign-apphost.proj
@@ -1,11 +1,17 @@
 <Project>
-  <Target Name="SignAppHost" AfterTargets="_CreateAppHost" Condition="'$(AppHostIntermediatePath)' != ''">
+  <Target Name="SignAppHost" AfterTargets="_CreateAppHost"
+          Condition="'$(AppHostIntermediatePath)' != ''
+                     and ($(RuntimeIdentifier.StartsWith('osx')) or $(AppHostRuntimeIdentifier.StartsWith('osx')))">
     <Exec Command='@codesign@ -f -s - "$(AppHostIntermediatePath)" 2>&amp;1'/>
   </Target>
-  <Target Name="UnsignBundle" BeforeTargets="GenerateSingleFileBundle" Condition="'$(PublishedSingleFileName)' != ''">
+  <Target Name="UnsignBundle" BeforeTargets="GenerateSingleFileBundle"
+          Condition="'$(PublishedSingleFileName)' != ''
+                     and ($(RuntimeIdentifier.StartsWith('osx')) or $(AppHostRuntimeIdentifier.StartsWith('osx')))">
     <Exec Command='@codesign@ --remove-signature "@(FilesToBundle)" 2>&amp;1' Condition="'%(FilesToBundle.RelativePath)' == '$(PublishedSingleFileName)'"/>
   </Target>
-  <Target Name="SignBundle" AfterTargets="GenerateSingleFileBundle" Condition="'$(PublishedSingleFilePath)' != ''">
+  <Target Name="SignBundle" AfterTargets="GenerateSingleFileBundle"
+          Condition="'$(PublishedSingleFilePath)' != ''
+                     and ($(RuntimeIdentifier.StartsWith('osx')) or $(AppHostRuntimeIdentifier.StartsWith('osx')))">
     <Exec Command='@codesign@ -f -s - "$(PublishedSingleFilePath)" 2>&amp;1'/>
   </Target>
 </Project>
