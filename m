From: "stuebinm" <stuebinm@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] {nixos,nixpkgs-basic-release-check.nix}: use NIXPKGS_ABORT_ON_WARN
Date: Mon, 22 Apr 2024 15:19:03 +0000
Message-ID: <306026.patch.a87b0a8305ee@nixpkgs.nixlore.dev>
In-Reply-To: <306026@nixpkgs.nixlore.dev>
References: <306026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306026/commits/a87b0a8305ee83e310c3d5fb70647ea84c53ae28
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as NIX_ABORT_ON_WARN has been deprecated.
---
 nixos/modules/misc/documentation.nix            | 2 +-
 pkgs/top-level/nixpkgs-basic-release-checks.nix | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
index 26323e14b901..c18abaf7b3f4 100644
--- a/nixos/modules/misc/documentation.nix
+++ b/nixos/modules/misc/documentation.nix
@@ -101,7 +101,7 @@ let
           libPath = filter (pkgs.path + "/lib");
           pkgsLibPath = filter (pkgs.path + "/pkgs/pkgs-lib");
           nixosPath = filter (pkgs.path + "/nixos");
-          NIX_ABORT_ON_WARN = warningsAreErrors;
+          NIXPKGS_ABORT_ON_WARN = warningsAreErrors;
           modules =
             "[ "
             + concatMapStringsSep " " (p: ''"${removePrefix "${modulesPath}/" (toString p)}"'') docModules.lazy
diff --git a/pkgs/top-level/nixpkgs-basic-release-checks.nix b/pkgs/top-level/nixpkgs-basic-release-checks.nix
index ea1889090328..1661dbaf132b 100644
--- a/pkgs/top-level/nixpkgs-basic-release-checks.nix
+++ b/pkgs/top-level/nixpkgs-basic-release-checks.nix
@@ -42,7 +42,7 @@ pkgs.runCommand "nixpkgs-release-checks"
 
         # To get a call trace; see https://nixos.org/manual/nixpkgs/stable/#function-library-lib.trivial.warn
         # Relies on impure eval
-        export NIX_ABORT_ON_WARN=true
+        export NIXPKGS_ABORT_ON_WARN=true
 
         set +e
         (
@@ -79,7 +79,7 @@ pkgs.runCommand "nixpkgs-release-checks"
             exit 1
         fi
 
-        # Catch any trace calls not caught by NIX_ABORT_ON_WARN (lib.warn)
+        # Catch any trace calls not caught by NIXPKGS_ABORT_ON_WARN (lib.warn)
         if [ -s eval-warnings.log ]; then
             echo "Nixpkgs on $platform evaluated with warnings, aborting"
             exit 1
