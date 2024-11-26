From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] space-station-14-launcher: fix fhsenv version
Date: Tue, 26 Nov 2024 20:49:59 +0000
Message-ID: <359409.patch.ea7b88c2876b@nixpkgs.nixlore.dev>
In-Reply-To: <359409@nixpkgs.nixlore.dev>
References: <359409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359409/commits/ea7b88c2876b5741b1714fcdf643fe06f774b889
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/space-station-14-launcher/default.nix             | 5 +++--
 .../space-station-14-launcher/space-station-14-launcher.nix  | 2 +-
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/space-station-14-launcher/default.nix b/pkgs/games/space-station-14-launcher/default.nix
index 606f0659c788..ecf1d8781a5a 100644
--- a/pkgs/games/space-station-14-launcher/default.nix
+++ b/pkgs/games/space-station-14-launcher/default.nix
@@ -14,7 +14,8 @@ let
   '';
 in
 buildFHSEnv rec {
-  name = "space-station-14-launcher-wrapped";
+  pname = "space-station-14-launcher-wrapped";
+  inherit (space-station-14-launcher) version;
 
   targetPkgs = pkgs: [
     space-station-14-launcher
@@ -35,6 +36,6 @@ buildFHSEnv rec {
     unwrapped = space-station-14-launcher;
   };
   meta = space-station-14-launcher.meta // {
-    mainProgram = name;
+    mainProgram = pname;
   };
 }
diff --git a/pkgs/games/space-station-14-launcher/space-station-14-launcher.nix b/pkgs/games/space-station-14-launcher/space-station-14-launcher.nix
index 9483561a4a1b..9ad8c3b335f6 100644
--- a/pkgs/games/space-station-14-launcher/space-station-14-launcher.nix
+++ b/pkgs/games/space-station-14-launcher/space-station-14-launcher.nix
@@ -27,7 +27,7 @@ let
   pname = "space-station-14-launcher";
 in
 buildDotnetModule rec {
-  inherit pname;
+  inherit pname version;
 
   # Workaround to prevent buildDotnetModule from overriding assembly versions.
   name = "${pname}-${version}";
