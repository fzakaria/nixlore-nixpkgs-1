From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] modrinth-app-unwrapped: add updateScript
Date: Thu, 03 Apr 2025 18:37:56 +0000
Message-ID: <395821.patch.776bff65fd53@nixpkgs.nixlore.dev>
In-Reply-To: <395821@nixpkgs.nixlore.dev>
References: <395821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395821/commits/776bff65fd53f65d1ed284fdc40a79960d432a50
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/modrinth-app-unwrapped/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
index bc3bf955a44c..b392149009a1 100644
--- a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
+++ b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
@@ -6,6 +6,7 @@
   desktop-file-utils,
   fetchFromGitHub,
   makeBinaryWrapper,
+  nix-update-script,
   nodejs,
   openssl,
   pkg-config,
@@ -73,6 +74,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
         $out/share/applications/Modrinth\ App.desktop
     '';
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Modrinth's game launcher";
     longDescription = ''
