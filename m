From: "Alexander Olzem" <olzemal@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Update zarf & fix ldflags
Date: Thu, 23 Jan 2025 16:15:47 +0000
Message-ID: <376168.patch.a99ecff9110e@nixpkgs.nixlore.dev>
In-Reply-To: <376168@nixpkgs.nixlore.dev>
References: <376168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376168/commits/a99ecff9110e61b136a27fd95eab90a3d8f7a828
X-GitHub-Login: olzemal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zarf/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/za/zarf/package.nix b/pkgs/by-name/za/zarf/package.nix
index 328b64a53e99..bc5ed1730501 100644
--- a/pkgs/by-name/za/zarf/package.nix
+++ b/pkgs/by-name/za/zarf/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule rec {
   pname = "zarf";
-  version = "0.41.0";
+  version = "0.46.0";
 
   src = fetchFromGitHub {
-    owner = "defenseunicorns";
+    owner = "zarf-dev";
     repo = "zarf";
     rev = "v${version}";
-    hash = "sha256-rY9xWqJ+2Yfs6VRHTF89LmuEruAavDI7MgBm4UFEuBs=";
+    hash = "sha256-oxqa/6FMj7Fq1chPTBIyMfsA3JqjukwvIgLc/gajXMY=";
   };
 
-  vendorHash = "sha256-Cz+w0tOEamCxf61hvQ03X/kXPY+qrmdBN8s26lr/wZ8=";
+  vendorHash = "sha256-hycNgwv/hPcgZoeBDAIppT/Lg8zX/bBhWYkK78+Rams=";
   proxyVendor = true;
 
   nativeBuildInputs = [ installShellFiles ];
@@ -25,6 +25,7 @@ buildGoModule rec {
   preBuild = ''
     mkdir -p build/ui
     touch build/ui/index.html
+    rm -rf hack/schema
   '';
 
   doCheck = false;
@@ -33,7 +34,7 @@ buildGoModule rec {
     "-s"
     "-w"
     "-X"
-    "github.com/defenseunicorns/zarf/src/config.CLIVersion=${src.rev}"
+    "github.com/zarf-dev/zarf/src/config.CLIVersion=${src.rev}"
     "-X"
     "k8s.io/component-base/version.gitVersion=v0.0.0+zarf${src.rev}"
     "-X"
