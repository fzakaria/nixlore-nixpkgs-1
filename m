From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubefirst: 2.5.0 -> 2.5.11
Date: Wed, 04 Sep 2024 11:29:21 +0000
Message-ID: <339516.patch.66e5ccd7eb92@nixpkgs.nixlore.dev>
In-Reply-To: <339516@nixpkgs.nixlore.dev>
References: <339516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339516/commits/66e5ccd7eb92c93f1da572b1cc3db6cb739f8294
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/kubefirst/default.nix         | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/cluster/kubefirst/default.nix b/pkgs/applications/networking/cluster/kubefirst/default.nix
index d9ccd5d5148f..54d7adb9bfb7 100644
--- a/pkgs/applications/networking/cluster/kubefirst/default.nix
+++ b/pkgs/applications/networking/cluster/kubefirst/default.nix
@@ -5,13 +5,13 @@
 
 buildGoModule rec {
   pname = "kubefirst";
-  version = "2.5.0";
+  version = "2.5.11";
 
   src = fetchFromGitHub {
-    owner = "kubefirst";
+    owner = "konstructio";
     repo = "kubefirst";
     rev = "refs/tags/v${version}";
-    hash = "sha256-1VadsiZZii6gI8vdTNfwmbBPuHcgPh4kWZ2jf/EkFKU=";
+    hash = "sha256-paGb/Ifslj2XsXhY99ETXs72s3vSXAUqTeGPg+Nviho=";
   };
 
   vendorHash = "sha256-tOCVDp9oClfeBsyZ6gv6HoGPjZByoxxAceV/wxQeBSA=";
@@ -19,7 +19,7 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X=github.com/kubefirst/runtime/configs.K1Version=v${version}"
+    "-X=github.com/konstructio/kubefirst-api/configs.K1Version=v${version}"
   ];
 
   doCheck = false;
@@ -27,8 +27,8 @@ buildGoModule rec {
   meta = with lib; {
     description = "Tool to create instant GitOps platforms that integrate some of the best tools in cloud native from scratch";
     mainProgram = "kubefirst";
-    homepage = "https://github.com/kubefirst/kubefirst/";
-    changelog = "https://github.com/kubefirst/kubefirst/releases/tag/v${version}";
+    homepage = "https://github.com/konstructio/kubefirst/";
+    changelog = "https://github.com/konstructio/kubefirst/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ qjoly ];
   };
