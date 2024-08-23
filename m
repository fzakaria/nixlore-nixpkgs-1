From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/36] dotnet-sdk-setup-hook: run pre/postConfigureNuGet hooks
Date: Fri, 23 Aug 2024 17:54:48 +0000
Message-ID: <336824.patch.ce92a4277ed5@nixpkgs.nixlore.dev>
In-Reply-To: <336824@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824/commits/ce92a4277ed5a94c6130c18ab2b780d0acca12b5
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh b/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh
index a4663075af69..760ffdf81052 100644
--- a/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh
+++ b/pkgs/development/compilers/dotnet/dotnet-sdk-setup-hook.sh
@@ -49,6 +49,8 @@ createNugetDirs() {
 }
 
 configureNuget() {
+    runHook preConfigureNuGet
+
     local x
 
     for x in "${!_nugetInputs[@]}"; do
@@ -97,6 +99,8 @@ configureNuget() {
            fi
        done
     fi
+
+    runHook postConfigureNuGet
 }
 
 if [[ -z ${dontConfigureNuget-} ]]; then
