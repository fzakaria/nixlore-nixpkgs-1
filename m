From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] timeshift: timeshift-launcher: hard-code the timeshift-gtk path
Date: Wed, 05 Feb 2025 20:01:54 +0000
Message-ID: <379687.patch.76129e66d75c@nixpkgs.nixlore.dev>
In-Reply-To: <379687@nixpkgs.nixlore.dev>
References: <379687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379687/commits/76129e66d75c7260ee11d7be4b3169c45908d72b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c00b800033c21aa39e0e6e4842ebc3deb21ca61d)
---
 pkgs/applications/backup/timeshift/unwrapped.nix | 4 ++--
 pkgs/applications/backup/timeshift/wrapper.nix   | 5 +++++
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/backup/timeshift/unwrapped.nix b/pkgs/applications/backup/timeshift/unwrapped.nix
index 04b75fb0b969..9fee16b83524 100644
--- a/pkgs/applications/backup/timeshift/unwrapped.nix
+++ b/pkgs/applications/backup/timeshift/unwrapped.nix
@@ -36,10 +36,10 @@ stdenv.mkDerivation rec {
     substituteInPlace ./src/Utility/IconManager.vala \
       --replace-fail "/usr/share" "$out/share"
 
-    # Substitute app_command to look for the `timeshift-gtk` in the same directory as the executed `timeshift-launcher`.
+    # Substitute app_command to look for the `timeshift-gtk` in $out.
     # Substitute the `pkexec ...` as a hack to run a GUI application like Timeshift as root without setting up the corresponding pkexec policy.
     substituteInPlace ./src/timeshift-launcher \
-      --replace-fail "app_command='timeshift-gtk'" ${lib.escapeShellArg ''app_command="$(realpath "$(dirname "$0")")/timeshift-gtk"''} \
+      --replace-fail "app_command='timeshift-gtk'" "app_command=$out/bin/timeshift-gtk" \
       --replace-fail ${lib.escapeShellArg ''pkexec ''${app_command}''} ${lib.escapeShellArg ''pkexec env DISPLAY="$DISPLAY" XAUTHORITY="$XAUTHORITY" "''${app_command}"''}
   '';
 
diff --git a/pkgs/applications/backup/timeshift/wrapper.nix b/pkgs/applications/backup/timeshift/wrapper.nix
index 5bbfffb94d46..fcef826ebd34 100644
--- a/pkgs/applications/backup/timeshift/wrapper.nix
+++ b/pkgs/applications/backup/timeshift/wrapper.nix
@@ -45,6 +45,11 @@ stdenvNoCC.mkDerivation {
     )
     wrapProgram "$out/bin/timeshift" "''${makeWrapperArgs[@]}"
     wrapProgram "$out/bin/timeshift-gtk" "''${gappsWrapperArgs[@]}"
+    # Substitute app_command to look for the `timeshift-gtk` in $out.
+    unlink "$out/bin/timeshift-launcher"
+    substitute ${lib.getExe' timeshift-unwrapped "timeshift-launcher"} "$out/bin/timeshift-launcher" \
+      --replace-fail "app_command=${lib.getExe' timeshift-unwrapped "timeshift-gtk"}" "app_command=$out/bin/timeshift-gtk"
+    chmod +x "$out/bin/timeshift-launcher"
   '';
 
   inherit (timeshift-unwrapped) meta;
