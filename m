From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] whoami: add installCheck
Date: Wed, 09 Apr 2025 14:55:04 +0000
Message-ID: <397396.patch.abedfe08ab71@nixpkgs.nixlore.dev>
In-Reply-To: <397396@nixpkgs.nixlore.dev>
References: <397396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397396/commits/abedfe08ab71cc7417648bf6fe2c7b6705d779ab
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whoami/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/wh/whoami/package.nix b/pkgs/by-name/wh/whoami/package.nix
index 6715a7fd1a63..28da64a7298f 100644
--- a/pkgs/by-name/wh/whoami/package.nix
+++ b/pkgs/by-name/wh/whoami/package.nix
@@ -22,6 +22,15 @@ buildGoModule (finalAttrs: {
 
   env.CGO_ENABLED = 0;
 
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    $out/bin/whoami --help 2> /dev/null
+
+    runHook postInstallCheck
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
