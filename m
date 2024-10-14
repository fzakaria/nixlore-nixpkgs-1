From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kubent: 0.7.2 -> 0.7.3
Date: Mon, 14 Oct 2024 15:19:19 +0000
Message-ID: <348553.patch.2b41b2c756bc@nixpkgs.nixlore.dev>
In-Reply-To: <348553@nixpkgs.nixlore.dev>
References: <348553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348553/commits/2b41b2c756bc5e52f90077e85d3866467e82f5fc
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/doitintl/kube-no-trouble/releases/tag/0.7.3

* convert sha256 to hash
* remove nested with
* nixfmt format
---
 .../networking/cluster/kubent/default.nix     | 25 ++++++++++++-------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/networking/cluster/kubent/default.nix b/pkgs/applications/networking/cluster/kubent/default.nix
index 75f4244ee142..df26d5e2cb50 100644
--- a/pkgs/applications/networking/cluster/kubent/default.nix
+++ b/pkgs/applications/networking/cluster/kubent/default.nix
@@ -1,20 +1,27 @@
-{ lib, buildGoModule, fetchFromGitHub, testers, kubent }:
+{
+  buildGoModule,
+  fetchFromGitHub,
+  kubent,
+  lib,
+  testers,
+}:
 
 buildGoModule rec {
   pname = "kubent";
-  version = "0.7.2";
+  version = "0.7.3";
 
   src = fetchFromGitHub {
     owner = "doitintl";
     repo = "kube-no-trouble";
     rev = version;
-    sha256 = "sha256-/gCbj0RDwV5E8kNkEu+37ilzw/A0BAXiYfHGPdkCsRs=";
+    hash = "sha256-7bn7DxbZ/Nqob7ZEWRy1UVg97FiJN5JWEgpH1CDz6jQ=";
   };
 
-  vendorHash = "sha256-6hp7mzE45Tlmt4ybhpdJLYCv+WqQ9ak2S47kJTwyGVI=";
+  vendorHash = "sha256-+V+/TK60V8NYUDfF5/EgSZg4CLBn6Mt57diiyXm179k=";
 
   ldflags = [
-    "-w" "-s"
+    "-w"
+    "-s"
     "-X main.version=v${version}"
   ];
 
@@ -26,11 +33,11 @@ buildGoModule rec {
     version = "v${version}";
   };
 
-  meta = with lib; {
-    homepage = "https://github.com/doitintl/kube-no-trouble";
+  meta = {
     description = "Easily check your cluster for use of deprecated APIs";
+    homepage = "https://github.com/doitintl/kube-no-trouble";
+    license = lib.licenses.mit;
     mainProgram = "kubent";
-    license = licenses.mit;
-    maintainers = with maintainers; [ peterromfeldhk ];
+    maintainers = with lib.maintainers; [ peterromfeldhk ];
   };
 }
