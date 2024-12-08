From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] electron-fiddle: fix fhsenv version
Date: Sun, 08 Dec 2024 11:09:25 +0000
Message-ID: <363165.patch.45bb6b2dfe05@nixpkgs.nixlore.dev>
In-Reply-To: <363165@nixpkgs.nixlore.dev>
References: <363165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363165/commits/45bb6b2dfe05db0407b835ee753adaaf5ecc95cf
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/electron-fiddle/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/el/electron-fiddle/package.nix b/pkgs/by-name/el/electron-fiddle/package.nix
index cde2dcae311c..7aa073a6df64 100644
--- a/pkgs/by-name/el/electron-fiddle/package.nix
+++ b/pkgs/by-name/el/electron-fiddle/package.nix
@@ -98,7 +98,7 @@ let
 
 in
 buildFHSEnv {
-  name = "electron-fiddle";
+  inherit pname version;
   runScript = "${electron}/bin/electron ${unwrapped}/lib/electron-fiddle/resources/app.asar";
 
   extraInstallCommands = ''
