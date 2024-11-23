From: "Jacek Galowicz" <jacek@galowicz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chickenPackages_5.chickenEggs.medea: fix build
Date: Sat, 23 Nov 2024 14:30:30 +0000
Message-ID: <358453.patch.11f190df1473@nixpkgs.nixlore.dev>
In-Reply-To: <358453@nixpkgs.nixlore.dev>
References: <358453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358453/commits/11f190df14737196ceb249c36973b74520c28bac
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fbbf8d36c267f08dacf9e074a0baf7f928d880e5)
---
 pkgs/development/compilers/chicken/5/overrides.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
index ec465aa8d783..876f41809f7a 100644
--- a/pkgs/development/compilers/chicken/5/overrides.nix
+++ b/pkgs/development/compilers/chicken/5/overrides.nix
@@ -95,6 +95,13 @@ in
         "-Wno-error=implicit-int"
       ];
     };
+  medea = old: {
+    # For some reason comparse gets interpreted as comparse 0.0.0
+    postPatch = ''
+      substituteInPlace medea.egg \
+        --replace-fail 'comparse "0.3.0"' 'comparse "0.0.0"'
+    '';
+  };
   # missing dependency in upstream egg
   mistie = addToPropagatedBuildInputs (with chickenEggs; [ srfi-1 ]);
   mosquitto = addToPropagatedBuildInputs ([ pkgs.mosquitto ]);
