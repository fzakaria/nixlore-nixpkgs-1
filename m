From: "Timon Schelling" <me@timon.zip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] beeper: hide version status element
Date: Thu, 24 Apr 2025 11:46:20 +0000
Message-ID: <401415.patch.55dfbf42869a@nixpkgs.nixlore.dev>
In-Reply-To: <401415@nixpkgs.nixlore.dev>
References: <401415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401415/commits/55dfbf42869a1965260dbc3af15d9464d2acb8ad
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beeper/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/be/beeper/package.nix b/pkgs/by-name/be/beeper/package.nix
index 53ca924fd665..7dd82a6802e4 100644
--- a/pkgs/by-name/be/beeper/package.nix
+++ b/pkgs/by-name/be/beeper/package.nix
@@ -27,6 +27,9 @@ let
 
       # prevent updates
       sed -i -E 's/executeDownload\([^)]+\)\{/executeDownload(){return;/g' $out/resources/app/build/main/main-entry-*.mjs
+
+      # hide version status element on about page otherwise a error message is shown
+      sed -i '$ a\.subview-prefs-about > div:nth-child(2) {display: none;}' $out/resources/app/build/renderer/PrefsPanes-*.css
     '';
   };
 in
