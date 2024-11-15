From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kpt: 0.39.3 -> 1.0.0-beta.55
Date: Fri, 15 Nov 2024 17:03:02 +0000
Message-ID: <356224.patch.6bbd4938ee9a@nixpkgs.nixlore.dev>
In-Reply-To: <356224@nixpkgs.nixlore.dev>
References: <356224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356224/commits/6bbd4938ee9afcc8ada32a442bc7bfd1fdc580d4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kp/kpt/package.nix | 31 +++++++++++++++++++------------
 1 file changed, 19 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/kp/kpt/package.nix b/pkgs/by-name/kp/kpt/package.nix
index ccccec1c8562..9c6de4cb3b80 100644
--- a/pkgs/by-name/kp/kpt/package.nix
+++ b/pkgs/by-name/kp/kpt/package.nix
@@ -1,28 +1,35 @@
-{ buildGoModule, fetchFromGitHub, lib, stdenv }:
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+}:
 
 buildGoModule rec {
   pname = "kpt";
-  version = "0.39.3";
+  version = "1.0.0-beta.55";
 
   src = fetchFromGitHub {
-    owner = "GoogleContainerTools";
+    owner = "kptdev";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-vidrKfmP0Lw6EYYufLDxh3ROOJ3hPIusDTI/Hr73NYM=";
+    hash = "sha256-MVrJUsMpt1L56ezy2b2G6Aac9kpe4QgfSosR+PeTuBQ=";
   };
 
-  vendorHash = "sha256-CoXlUX9hkP8gijA/vg19AS9030w95A2oKGD1wjzO8ak=";
+  vendorHash = "sha256-2jJCvBtTiIYmpxA92p8eZnKl1UO74pKr1YFRH14keZY=";
 
   subPackages = [ "." ];
 
-  ldflags = [ "-s" "-w" "-X github.com/GoogleContainerTools/kpt/run.version=${version}" ];
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/kptdev/kpt/run.version=${version}"
+  ];
 
-  meta = with lib; {
-    description = "Toolkit to help you manage, manipulate, customize, and apply Kubernetes Resource configuration data files";
+  meta = {
+    description = "Automate Kubernetes Configuration Editing";
     mainProgram = "kpt";
-    homepage = "https://googlecontainertools.github.io/kpt/";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ mikefaille ];
-    broken = stdenv.hostPlatform.isDarwin;
+    homepage = "https://github.com/kptdev/kpt";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ mikefaille ];
   };
 }
