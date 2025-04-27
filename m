From: "Xarvex" <dev.ellz6@xarvex.simplelogin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vencord: include `package.json` checked by Vesktop
Date: Sun, 27 Apr 2025 10:00:56 +0000
Message-ID: <402246.patch.e7fab7148022@nixpkgs.nixlore.dev>
In-Reply-To: <402246@nixpkgs.nixlore.dev>
References: <402246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402246/commits/e7fab7148022d79dc3ed2e2ae2f6ea9db4e4ff15
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check for package.json is now being done in 1.5.6 of Vesktop, add this file to
the package output so the validity check passes.

See: https://github.com/Vencord/Vesktop/commit/d39c54b3ee5a2c8374af6d6586261b12e9fca489
(cherry picked from commit 75f676844c9002d6317404da606257694a5a8321)
---
 pkgs/by-name/ve/vencord/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ve/vencord/package.nix b/pkgs/by-name/ve/vencord/package.nix
index 099f7996246a..b0dbbf1433d9 100644
--- a/pkgs/by-name/ve/vencord/package.nix
+++ b/pkgs/by-name/ve/vencord/package.nix
@@ -66,6 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
+    cp package.json $out # Presence is checked by Vesktop.
     cp -r dist/${lib.optionalString buildWebExtension "chromium-unpacked/"} $out
 
     runHook postInstall
