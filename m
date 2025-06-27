From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] adguardhome: modernize
Date: Fri, 27 Jun 2025 13:09:42 +0000
Message-ID: <420525.patch.e10eed94d8e6@nixpkgs.nixlore.dev>
In-Reply-To: <420525@nixpkgs.nixlore.dev>
References: <420525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420525/commits/e10eed94d8e6d2488ffae8498205b103c7d27e15
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/adguardhome/default.nix | 26 ++++++++++++++++++--------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/pkgs/servers/adguardhome/default.nix b/pkgs/servers/adguardhome/default.nix
index efdfc94c42bf..3b2db9ab6b80 100644
--- a/pkgs/servers/adguardhome/default.nix
+++ b/pkgs/servers/adguardhome/default.nix
@@ -4,22 +4,23 @@
   buildGoModule,
   buildNpmPackage,
   nixosTests,
+  testers,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "adguardhome";
   version = "0.107.63";
   src = fetchFromGitHub {
     owner = "AdguardTeam";
     repo = "AdGuardHome";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-yu+rw1is5Egs1O2mww8MGe48Cl74j7RULm4FB2JhQN4=";
   };
 
   vendorHash = "sha256-9w2P3kNSf8I6tGq3K0ULoV+qeq3rUzrevDC+mktfsis=";
 
   dashboard = buildNpmPackage {
-    inherit src;
+    inherit (finalAttrs) src;
     name = "dashboard";
     postPatch = ''
       cd client
@@ -33,25 +34,34 @@ buildGoModule rec {
   };
 
   preBuild = ''
-    cp -r ${dashboard}/build/static build
+    cp -r ${finalAttrs.dashboard}/build/static build
   '';
 
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/AdguardTeam/AdGuardHome/internal/version.version=${finalAttrs.version}"
+  ];
+
   passthru = {
     updateScript = ./update.sh;
     schema_version = 29;
     tests.adguardhome = nixosTests.adguardhome;
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+    };
   };
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/AdguardTeam/AdGuardHome";
     description = "Network-wide ads & trackers blocking DNS server";
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       numkem
       iagoq
       rhoriguchi
       baksa
     ];
-    license = licenses.gpl3Only;
+    license = lib.licenses.gpl3Only;
     mainProgram = "AdGuardHome";
   };
-}
+})
