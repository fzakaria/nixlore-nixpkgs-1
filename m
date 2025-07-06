From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bosh-cli: reference casual openssh
Date: Sun, 06 Jul 2025 20:41:43 +0000
Message-ID: <423021.patch.de2b0ffc0bcc@nixpkgs.nixlore.dev>
In-Reply-To: <423021@nixpkgs.nixlore.dev>
References: <423021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423021/commits/de2b0ffc0bcc8a8af98c1d3e5fc9104dac5e9897
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bosh-cli/package.nix | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bo/bosh-cli/package.nix b/pkgs/by-name/bo/bosh-cli/package.nix
index a6c40f7f20ec..3c219ce4a08f 100644
--- a/pkgs/by-name/bo/bosh-cli/package.nix
+++ b/pkgs/by-name/bo/bosh-cli/package.nix
@@ -29,10 +29,20 @@ buildGoModule rec {
 
   doCheck = false;
 
-  postInstall = ''
-    mv $out/bin/bosh-cli $out/bin/bosh
-    wrapProgram $out/bin/bosh --prefix PATH : '${lib.makeBinPath [ openssh ]}'
-  '';
+  postInstall =
+    let
+      runtimeDependencies = [
+        (openssh.override ({
+          withSecurityKey = false;
+          withFIDO = false;
+          withPAM = false;
+        }))
+      ];
+    in
+    ''
+      mv $out/bin/bosh-cli $out/bin/bosh
+      wrapProgram $out/bin/bosh --prefix PATH : '${lib.makeBinPath runtimeDependencies}'
+    '';
 
   meta = {
     description = "Command line interface to CloudFoundry BOSH";
