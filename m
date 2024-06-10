From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] streamdeck-ui: remove nested with, add downloadPage
Date: Mon, 10 Jun 2024 20:06:45 +0000
Message-ID: <318899.patch.0e310bec54ae@nixpkgs.nixlore.dev>
In-Reply-To: <318899@nixpkgs.nixlore.dev>
References: <318899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318899/commits/0e310bec54ae33b87f0daf39172269d8dae8c9be
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/streamdeck-ui/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/streamdeck-ui/default.nix b/pkgs/applications/misc/streamdeck-ui/default.nix
index 9adbea933593..7ed88182e62c 100644
--- a/pkgs/applications/misc/streamdeck-ui/default.nix
+++ b/pkgs/applications/misc/streamdeck-ui/default.nix
@@ -122,11 +122,12 @@ python3Packages.buildPythonApplication rec {
     xvfb-run pytest tests
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Linux compatible UI for the Elgato Stream Deck";
+    downloadPage = "https://github.com/streamdeck-linux-gui/streamdeck-linux-gui/";
     homepage = "https://streamdeck-linux-gui.github.io/streamdeck-linux-gui/";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     mainProgram = "streamdeck";
-    maintainers = with maintainers; [ majiir ];
+    maintainers = with lib.maintainers; [ majiir ];
   };
 }
