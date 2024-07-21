From: "Peter Kling" <1018801+pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] review (SuperSandro2000): cleaner wrapper name
Date: Sun, 21 Jul 2024 11:48:38 +0000
Message-ID: <328890.patch.4b56fd0e8372@nixpkgs.nixlore.dev>
In-Reply-To: <328890@nixpkgs.nixlore.dev>
References: <328890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328890/commits/4b56fd0e83725b758e3b109d2e07e35a6da2529f
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/espanso-capdacoverride/default.nix       | 2 +-
 .../programs/espanso-capdacoverride/espanso-capdacoverride.nix  | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/espanso-capdacoverride/default.nix b/nixos/modules/programs/espanso-capdacoverride/default.nix
index 40c7a61f1651..03af0e5203ca 100644
--- a/nixos/modules/programs/espanso-capdacoverride/default.nix
+++ b/nixos/modules/programs/espanso-capdacoverride/default.nix
@@ -48,7 +48,7 @@ in
         })
       ];
 
-      security.wrappers."${pkgs.espanso-wayland.meta.mainProgram}" = {
+      security.wrappers."espanso-wayland" = {
         source = lib.getExe pkgs.espanso-wayland;
         capabilities = "cap_dac_override+p";
         owner = "root";
diff --git a/nixos/modules/programs/espanso-capdacoverride/espanso-capdacoverride.nix b/nixos/modules/programs/espanso-capdacoverride/espanso-capdacoverride.nix
index 48822ac9f2e8..eb7698e710fa 100644
--- a/nixos/modules/programs/espanso-capdacoverride/espanso-capdacoverride.nix
+++ b/nixos/modules/programs/espanso-capdacoverride/espanso-capdacoverride.nix
@@ -27,7 +27,7 @@ let
     };
 
     postPatch = ''
-      substitute ${wrapperLibSource} lib.c --subst-var-by to "${capDacOverrideWrapperDir}/espanso"
+      substitute ${wrapperLibSource} lib.c --subst-var-by to "${capDacOverrideWrapperDir}/espanso-wayland"
       cc -fPIC -shared lib.c -o ${wrapperLibName}
     '';
 
