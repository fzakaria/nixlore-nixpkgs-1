From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] testers.hasPkgConfigModules: Remove redundant / broken conditional
Date: Fri, 10 May 2024 08:53:22 +0000
Message-ID: <310535.patch.e098dfc3796b@nixpkgs.nixlore.dev>
In-Reply-To: <310535@nixpkgs.nixlore.dev>
References: <310535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310535/commits/e098dfc3796b9eb0dde355e7fa4a4c25f85e412c
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/testers/hasPkgConfigModules/tester.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/testers/hasPkgConfigModules/tester.nix b/pkgs/build-support/testers/hasPkgConfigModules/tester.nix
index b6bce96d5ad1..8abad13fcac5 100644
--- a/pkgs/build-support/testers/hasPkgConfigModules/tester.nix
+++ b/pkgs/build-support/testers/hasPkgConfigModules/tester.nix
@@ -56,7 +56,7 @@ runCommand testName {
       fi
     done
 
-    if [[ $notFound -eq 0 ]] && ([[ $versionMismatch -eq 0 ]] || [[ "$versionCheck" == false ]]); then
+    if [[ $notFound -eq 0 ]] && [[ $versionMismatch -eq 0 ]]; then
       exit 0
     fi
     if [[ $notFound -ne 0 ]]; then
