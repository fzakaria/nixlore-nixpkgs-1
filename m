From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cosmic-wallpapers: Use license-compliance-hook
Date: Mon, 04 Nov 2024 19:44:17 +0000
Message-ID: <353697.patch.443f995fdafc@nixpkgs.nixlore.dev>
In-Reply-To: <353697@nixpkgs.nixlore.dev>
References: <353697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353697/commits/443f995fdafcafb17b6e1542ff085f769b793666
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-wallpapers/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/co/cosmic-wallpapers/package.nix b/pkgs/by-name/co/cosmic-wallpapers/package.nix
index d98223acbb1f..359940081bcb 100644
--- a/pkgs/by-name/co/cosmic-wallpapers/package.nix
+++ b/pkgs/by-name/co/cosmic-wallpapers/package.nix
@@ -3,6 +3,7 @@
   stdenvNoCC,
   fetchFromGitHub,
   fetchpatch,
+  license-compliance-hook,
   nix-update-script,
 }:
 
@@ -28,6 +29,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   makeFlags = [ "prefix=$(out)" ];
 
+  __structuredAttrs = true;
+  nativeBuildInputs = [ license-compliance-hook ];
+
+  includeLicenses = {
+    inherit (lib.licensesSpdx) "CC-BY-4.0";
+    ATTRIBUTION = "README.md";
+  };
+
   passthru.updateScript = nix-update-script {
     extraArgs = [
       "--version-regex"
