From: "tri-ler" <tylerh689@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] octoprint.python.pkgs.obico: init at 2.4.10
Date: Thu, 08 Feb 2024 00:40:45 +0000
Message-ID: <287098.patch.893f3dd59036@nixpkgs.nixlore.dev>
In-Reply-To: <287098@nixpkgs.nixlore.dev>
References: <287098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287098/commits/893f3dd59036308b6c1279d4a6cfd766884f8e1a
X-GitHub-Login: tri-ler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/octoprint/plugins.nix | 24 ++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/pkgs/applications/misc/octoprint/plugins.nix b/pkgs/applications/misc/octoprint/plugins.nix
index eccc8e8da415..16aa80dd19bb 100644
--- a/pkgs/applications/misc/octoprint/plugins.nix
+++ b/pkgs/applications/misc/octoprint/plugins.nix
@@ -307,6 +307,30 @@ in
     };
   };
 
+  obico = buildPlugin rec {
+    pname = "obico";
+    version = "2.4.10";
+
+    src = fetchFromGitHub {
+      owner = "TheSpaghettiDetective";
+      repo = "OctoPrint-Obico";
+      rev = version;
+      sha256 = "sha256-1i6c8b1sksh8GLiOT5RjCsIwd9aF9u+k4Kuiz+kG/30=";
+    };
+
+    propagatedBuildInputs = with super; [
+      backoff
+      entry-sdk
+      bson
+    ];
+
+    meta = with lib; {
+      description = "Securely monitor and control your OctoPrint-connected printer from anywhere for free with Obico. Get unlimited live webcam streaming, full OctoPrint remote access, printer status notifications, and a free companion mobile app for iOS and Android. The best part? AI-powered failure detection watches your prints so you don’t have to.";
+      homepage = "https://www.obico.io/";
+      license = licenses.agpl3;
+    };
+  };
+
   printtimegenius = buildPlugin rec {
     pname = "printtimegenius";
     version = "2.3.1";
