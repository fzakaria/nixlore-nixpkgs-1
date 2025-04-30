From: "Neyts Zupan" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] paretosecurity: 0.1.3 -> 0.1.4
Date: Wed, 30 Apr 2025 22:10:01 +0000
Message-ID: <403162.patch.f51f975fd6b3@nixpkgs.nixlore.dev>
In-Reply-To: <403162@nixpkgs.nixlore.dev>
References: <403162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403162/commits/f51f975fd6b39a561d9ea627891d060e12f32420
X-GitHub-Login: phicyclist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also:
* install desktop entry
* install paretosecurity:// URL handler
* install app icon
---
 pkgs/by-name/pa/paretosecurity/package.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/paretosecurity/package.nix b/pkgs/by-name/pa/paretosecurity/package.nix
index 25728d4e32a3..f88f9bac3f2e 100644
--- a/pkgs/by-name/pa/paretosecurity/package.nix
+++ b/pkgs/by-name/pa/paretosecurity/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule rec {
   pname = "paretosecurity";
-  version = "0.1.3";
+  version = "0.1.4";
 
   src = fetchFromGitHub {
     owner = "ParetoSecurity";
     repo = "agent";
     rev = version;
-    hash = "sha256-ovyfHqLCf5U3UR1HfoA+UQhqLZ6IaILcpqptPRQsb60=";
+    hash = "sha256-qHHpqcVrjWTzYtRSufogceUiroeNru0J7qRFNlGCYC0=";
   };
 
   vendorHash = "sha256-7mKAFkKGpBOjXc3J/sfF3k3pJF53tFybXZgbfJInuSY=";
@@ -43,6 +43,17 @@ buildGoModule rec {
     install -Dm444 ${src}/apt/paretosecurity-trayicon.service $out/lib/systemd/user/paretosecurity-trayicon.service
     substituteInPlace $out/lib/systemd/user/paretosecurity-trayicon.service \
         --replace-fail "/usr/bin/paretosecurity" "$out/bin/paretosecurity"
+
+    # Install .desktop files
+     install -Dm444 ${src}/apt/ParetoSecurity.desktop $out/share/applications/ParetoSecurity.desktop
+     substituteInPlace $out/share/applications/ParetoSecurity.desktop \
+         --replace-fail "/usr/bin/paretosecurity" "$out/bin/paretosecurity"
+     install -Dm444 ${src}/apt/ParetoSecurityLink.desktop $out/share/applications/ParetoSecurityLink.desktop
+     substituteInPlace $out/share/applications/ParetoSecurityLink.desktop \
+         --replace-fail "/usr/bin/paretosecurity" "$out/bin/paretosecurity"
+
+     # Install icon
+     install -Dm444 ${src}/assets/icon.png $out/share/icons/hicolor/512x512/apps/ParetoSecurity.png
   '';
 
   passthru.tests = {
