From: "Darragh Elliott" <me@delliott.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddns-updater: 2.7.0 -> 2.9.0
Date: Sat, 11 Jan 2025 12:17:30 +0000
Message-ID: <372915.patch.99f659a0a57a@nixpkgs.nixlore.dev>
In-Reply-To: <372915@nixpkgs.nixlore.dev>
References: <372915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372915/commits/99f659a0a57ada169379ce132dd7db3d8fc001cd
X-GitHub-Login: delliottxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dd/ddns-updater/package.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/dd/ddns-updater/package.nix b/pkgs/by-name/dd/ddns-updater/package.nix
index 8ceaeecd14de..1d3364428a5b 100644
--- a/pkgs/by-name/dd/ddns-updater/package.nix
+++ b/pkgs/by-name/dd/ddns-updater/package.nix
@@ -7,23 +7,23 @@
 }:
 buildGoModule rec {
   pname = "ddns-updater";
-  version = "2.7.0";
+  version = "2.9.0";
 
   src = fetchFromGitHub {
     owner = "qdm12";
     repo = "ddns-updater";
     rev = "v${version}";
-    hash = "sha256-U8Vw7dsj/efqvpooT3QQjNp41AuGYJ/Gz/pA8Em3diE=";
+    hash = "sha256-Vvk3owtSpwstmC5UaVyUEY+FW25KA+nYp2dOqiP4HTs=";
   };
 
-  vendorHash = "sha256-M9Al3zl2Ltv4yWdyRB3+9zpTr3foliu5WweImHltz3M=";
+  vendorHash = "sha256-RKaUgE/cdzattMWMxiJ5fIXjx3IKE+On6dT/P6y4wqU=";
 
   ldflags = [
     "-s"
     "-w"
   ];
 
-  subPackages = [ "cmd/updater" ];
+  subPackages = [ "cmd/ddns-updater" ];
 
   passthru = {
     tests = {
@@ -32,10 +32,6 @@ buildGoModule rec {
     updateScript = nix-update-script { };
   };
 
-  postInstall = ''
-    mv $out/bin/updater $out/bin/ddns-updater
-  '';
-
   meta = with lib; {
     description = "Container to update DNS records periodically with WebUI for many DNS providers";
     homepage = "https://github.com/qdm12/ddns-updater";
