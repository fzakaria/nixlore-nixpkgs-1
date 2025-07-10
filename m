From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] yq-go: use finalAttrs.finalPackage
Date: Thu, 10 Jul 2025 03:43:33 +0000
Message-ID: <423943.patch.a3932b626d4c@nixpkgs.nixlore.dev>
In-Reply-To: <423943@nixpkgs.nixlore.dev>
References: <423943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423943/commits/a3932b626d4c852643f9933487deb47dd099cbee
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yq/yq-go/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/yq/yq-go/package.nix b/pkgs/by-name/yq/yq-go/package.nix
index eea67ec76472..2703d396ba0e 100644
--- a/pkgs/by-name/yq/yq-go/package.nix
+++ b/pkgs/by-name/yq/yq-go/package.nix
@@ -5,7 +5,6 @@
   fetchFromGitHub,
   installShellFiles,
   runCommand,
-  yq-go,
   nix-update-script,
 }:
 
@@ -33,8 +32,8 @@ buildGoModule (finalAttrs: {
 
   passthru = {
     tests = {
-      simple = runCommand "${finalAttrs.pname}-test" { } ''
-        echo "test: 1" | ${yq-go}/bin/yq eval -j > $out
+      simple = runCommand "yq-go-test" { } ''
+        echo "test: 1" | ${finalAttrs.finalPackage}/bin/yq eval -j > $out
         [ "$(cat $out | tr -d $'\n ')" = '{"test":1}' ]
       '';
     };
