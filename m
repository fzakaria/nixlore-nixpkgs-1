From: "Laurent Arnoud" <laurent.arnoud@platform.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] platformsh: add postInstallCheck
Date: Thu, 23 May 2024 13:01:41 +0000
Message-ID: <313979.patch.4ce8fa57dfd7@nixpkgs.nixlore.dev>
In-Reply-To: <313979@nixpkgs.nixlore.dev>
References: <313979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313979/commits/4ce8fa57dfd7d61edd61b08d137bcdaff96c308f
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

avoid regression fixed on https://github.com/NixOS/nixpkgs/pull/312610
package name is platformsh but main program is `platform`
---
 pkgs/by-name/pl/platformsh/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/pl/platformsh/package.nix b/pkgs/by-name/pl/platformsh/package.nix
index 6bf7a9a9c9b4..3b0d70e2d75e 100644
--- a/pkgs/by-name/pl/platformsh/package.nix
+++ b/pkgs/by-name/pl/platformsh/package.nix
@@ -50,6 +50,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  doInstallCheck = true;
+
+  postInstallCheck = ''
+    stat "''${!outputBin}/bin/${finalAttrs.meta.mainProgram}"
+  '';
+
   passthru = {
     tests.version = testers.testVersion {
       inherit (finalAttrs) version;
