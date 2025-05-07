From: "Mattias Cockburn" <mattias.cockburn@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zarf: 0.41.0 -> 0.54.0
Date: Wed, 07 May 2025 22:18:52 +0000
Message-ID: <405077.patch.47adab9257ae@nixpkgs.nixlore.dev>
In-Reply-To: <405077@nixpkgs.nixlore.dev>
References: <405077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405077/commits/47adab9257aee0c871f99f4aa9bfc7d962c0c197
X-GitHub-Login: mattiascockburn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zarf/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/za/zarf/package.nix b/pkgs/by-name/za/zarf/package.nix
index 328b64a53e99..ad9d25b60d3a 100644
--- a/pkgs/by-name/za/zarf/package.nix
+++ b/pkgs/by-name/za/zarf/package.nix
@@ -8,10 +8,10 @@
 
 buildGoModule rec {
   pname = "zarf";
-  version = "0.41.0";
+  version = "0.54.0";
 
   src = fetchFromGitHub {
-    owner = "defenseunicorns";
+    owner = "zarf-dev";
     repo = "zarf";
     rev = "v${version}";
     hash = "sha256-rY9xWqJ+2Yfs6VRHTF89LmuEruAavDI7MgBm4UFEuBs=";
@@ -33,7 +33,7 @@ buildGoModule rec {
     "-s"
     "-w"
     "-X"
-    "github.com/defenseunicorns/zarf/src/config.CLIVersion=${src.rev}"
+    "github.com/zarf-dev/zarf/src/config.CLIVersion=${src.rev}"
     "-X"
     "k8s.io/component-base/version.gitVersion=v0.0.0+zarf${src.rev}"
     "-X"
@@ -53,7 +53,7 @@ buildGoModule rec {
   meta = with lib; {
     description = "DevSecOps for Air Gap & Limited-Connection Systems. https://zarf.dev";
     mainProgram = "zarf";
-    homepage = "https://github.com/defenseunicorns/zarf.git";
+    homepage = "https://zarf.dev";
     license = licenses.asl20;
     maintainers = with maintainers; [ ragingpastry ];
   };
