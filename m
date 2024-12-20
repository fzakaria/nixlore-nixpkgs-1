From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] home-assistant-custom-components.solis-sensor: add update script to package
Date: Fri, 20 Dec 2024 16:00:05 +0000
Message-ID: <366858.patch.f46af671f178@nixpkgs.nixlore.dev>
In-Reply-To: <366858@nixpkgs.nixlore.dev>
References: <366858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366858/commits/f46af671f1780d0fe49f490fc88eaf3a5ea9f693
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/solis-sensor/package.nix  | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/home-assistant/custom-components/solis-sensor/package.nix b/pkgs/servers/home-assistant/custom-components/solis-sensor/package.nix
index 173c3220a6fb..c417635d70b7 100644
--- a/pkgs/servers/home-assistant/custom-components/solis-sensor/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/solis-sensor/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   buildHomeAssistantComponent,
   aiofiles,
+  nix-update-script,
 }:
 
 buildHomeAssistantComponent rec {
@@ -21,6 +22,8 @@ buildHomeAssistantComponent rec {
 
   dontCheckManifest = true; # aiofiles version constraint mismatch
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Home Assistant integration for the SolisCloud PV Monitoring portal via SolisCloud API";
     changelog = "https://github.com/hultenvp/solis-sensor/releases/tag/v${version}";
