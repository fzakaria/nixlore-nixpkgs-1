From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] erlang: switch to nix-update-script
Date: Thu, 29 May 2025 14:09:55 +0000
Message-ID: <412090.patch.54242139810f@nixpkgs.nixlore.dev>
In-Reply-To: <412090@nixpkgs.nixlore.dev>
References: <412090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412090/commits/54242139810fa343638b4ee50ba99a867a096d27
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/erlang/generic-builder.nix   | 39 +++++--------------
 1 file changed, 10 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
index 1943a92bbd6b..4ca3312609a1 100644
--- a/pkgs/development/interpreters/erlang/generic-builder.nix
+++ b/pkgs/development/interpreters/erlang/generic-builder.nix
@@ -9,6 +9,7 @@
   libxml2,
   libxslt,
   ncurses,
+  nix-update-script,
   openssl,
   perl,
   runtimeShell,
@@ -23,11 +24,6 @@
   wxSupport ? true,
   # systemd support for epmd
   systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
-  # updateScript deps
-  writeScript,
-  common-updater-scripts,
-  coreutils,
-  git,
   wrapGAppsHook3,
   zlib,
 }:
@@ -104,6 +100,7 @@ let
     ;
   wxPackages2 = if stdenv.hostPlatform.isDarwin then [ wxGTK ] else wxPackages;
 
+  major = builtins.head (builtins.splitVersion version);
 in
 stdenv.mkDerivation (
   {
@@ -201,30 +198,14 @@ stdenv.mkDerivation (
     '';
 
     passthru = {
-      updateScript =
-        let
-          major = builtins.head (builtins.splitVersion version);
-        in
-        writeScript "update.sh" ''
-          #!${stdenv.shell}
-          set -ox errexit
-          PATH=${
-            lib.makeBinPath [
-              common-updater-scripts
-              coreutils
-              git
-              gnused
-            ]
-          }
-          latest=$(list-git-tags --url=https://github.com/erlang/otp.git | sed -n 's/^OTP-${major}/${major}/p' | sort -V | tail -1)
-          if [ "$latest" != "${version}" ]; then
-            nixpkgs="$(git rev-parse --show-toplevel)"
-            nix_file="$nixpkgs/pkgs/development/interpreters/erlang/${major}.nix"
-            update-source-version ${baseName}_${major} "$latest" --version-key=version --print-changes --file="$nix_file"
-          else
-            echo "${baseName}R${major} is already up-to-date"
-          fi
-        '';
+      updateScript = nix-update-script {
+        extraArgs = [
+          "--version-regex"
+          "OTP-(${major}.*)"
+          "--override-filename"
+          "pkgs/development/interpreters/erlang/${major}.nix"
+        ];
+      };
     };
 
     meta =
