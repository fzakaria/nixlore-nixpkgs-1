From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanata: add a version check using versionCheckHook
Date: Fri, 11 Oct 2024 00:35:35 +0000
Message-ID: <347822.patch.0eabd560ceb6@nixpkgs.nixlore.dev>
In-Reply-To: <347822@nixpkgs.nixlore.dev>
References: <347822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347822/commits/0eabd560ceb6047b311a6c2b1638d7ba96c2187f
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/kanata/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/system/kanata/default.nix b/pkgs/tools/system/kanata/default.nix
index b55d5227b0d1..f4b0cbbb629a 100644
--- a/pkgs/tools/system/kanata/default.nix
+++ b/pkgs/tools/system/kanata/default.nix
@@ -5,6 +5,7 @@
 , fetchFromGitHub
 , jq
 , moreutils
+, versionCheckHook
 , nix-update-script
 , withCmd ? false
 }:
@@ -51,6 +52,11 @@ rustPlatform.buildRustPackage rec {
     install -Dm 444 assets/kanata-icon.svg $out/share/icons/hicolor/scalable/apps/kanata.svg
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
   passthru = {
     updateScript = nix-update-script { };
   };
