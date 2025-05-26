From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/limine: substituteAll -> replaceVarsWith
Date: Mon, 26 May 2025 07:54:36 +0000
Message-ID: <411047.patch.7e08f03a7b59@nixpkgs.nixlore.dev>
In-Reply-To: <411047@nixpkgs.nixlore.dev>
References: <411047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411047/commits/7e08f03a7b5955ed30d9962532b097cbb96c117f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e51e0da386fa40ba26d72c92f61e387c45ef964d)
---
 nixos/modules/system/boot/loader/limine/limine.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
index 182868bd6973..14aa49ae579d 100644
--- a/nixos/modules/system/boot/loader/limine/limine.nix
+++ b/nixos/modules/system/boot/loader/limine/limine.nix
@@ -358,12 +358,13 @@ in
 
       system = {
         boot.loader.id = "limine";
-        build.installBootLoader = pkgs.substituteAll {
+        build.installBootLoader = pkgs.replaceVarsWith {
           src = ./limine-install.py;
           isExecutable = true;
-
-          python3 = pkgs.python3.withPackages (python-packages: [ python-packages.psutil ]);
-          configPath = limineInstallConfig;
+          replacements = {
+            python3 = pkgs.python3.withPackages (python-packages: [ python-packages.psutil ]);
+            configPath = limineInstallConfig;
+          };
         };
       };
     })
