From: "tri-ler" <tylerh689@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] octoprint.python.pkgs.prusaslicerthumbnails: init at 1.0.6
Date: Thu, 08 Feb 2024 00:40:49 +0000
Message-ID: <287098.patch.b83905c3e19e@nixpkgs.nixlore.dev>
In-Reply-To: <287098@nixpkgs.nixlore.dev>
References: <287098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287098/commits/b83905c3e19eb6340030ea1403f2a3e991f4ece7
X-GitHub-Login: tri-ler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/octoprint/plugins.nix | 22 ++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/applications/misc/octoprint/plugins.nix b/pkgs/applications/misc/octoprint/plugins.nix
index 6a79d99030a5..f9366b821df7 100644
--- a/pkgs/applications/misc/octoprint/plugins.nix
+++ b/pkgs/applications/misc/octoprint/plugins.nix
@@ -383,6 +383,28 @@ in
     };
   };
 
+  prusaslicerthumbnails = buildPlugin rec {
+    pname = "prusaslicerthumbnails";
+    version = "1.0.6";
+
+    src = fetchFromGitHub {
+      owner = "jneilliii";
+      repo = "OctoPrint-PrusaSlicerThumbnails";
+      rev = version;
+      sha256 = "sha256-Qk6VrHau1tLSbrPGM0gYscGa6YAXc0Zp0X9HahXA5gE";
+    };
+
+    propagatedBuildInputs = with super; [
+      psutil
+    ];
+
+    meta = with lib; {
+      description = "Plugin that extracts thumbnails from uploaded gcode files sliced by PrusaSlicer.";
+      homepage = "https://github.com/jneilliii/OctoPrint-PrusaSlicerThumbnails";
+      license = licenses.agpl3;
+    };
+  };
+  
   psucontrol = buildPlugin rec {
     pname = "psucontrol";
     version = "1.0.6";
