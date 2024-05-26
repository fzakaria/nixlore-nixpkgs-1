From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nixos-jobserver: init
Date: Sun, 26 May 2024 16:48:29 +0000
Message-ID: <314888.patch.e97220ecf1e8@nixpkgs.nixlore.dev>
In-Reply-To: <314888@nixpkgs.nixlore.dev>
References: <314888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314888/commits/e97220ecf1e8887b949e4e16547bf0334826d076
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Raito Bezarius <masterancpp@gmail.com>
---
 doc/stdenv/stdenv.chapter.md                  |  4 +-
 nixos/modules/module-list.nix                 |  1 +
 .../modules/services/misc/nixos-jobserver.nix | 80 +++++++++++++++++++
 pkgs/stdenv/generic/setup.sh                  |  4 +-
 4 files changed, 85 insertions(+), 4 deletions(-)
 create mode 100644 nixos/modules/services/misc/nixos-jobserver.nix

diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index 4e1a41405006..a2d259dfef19 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -1368,8 +1368,8 @@ Helper function for running a command as a client of the global jobserver, if ap
 but separators must always be given.
 
 **Note**:
-The global jobserver must be bound to `/jobserver` in the Nix sandbox to be found by this function.
-If the provided `/jobserver` is not a `nixos-jobserver` token file it will not be used.
+The global jobserver must be bound to `/build-support/jobserver` in the Nix sandbox to be found by this function.
+If the provided `/build-support/jobserver` is not a `nixos-jobserver` token file it will not be used.
 
 Example:
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 76fa899ef7ce..09a927904ff3 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -759,6 +759,7 @@
   ./services/misc/nitter.nix
   ./services/misc/nix-gc.nix
   ./services/misc/nix-optimise.nix
+  ./services/misc/nixos-jobserver.nix
   ./services/misc/nix-ssh-serve.nix
   ./services/misc/novacomd.nix
   ./services/misc/ntfy-sh.nix
diff --git a/nixos/modules/services/misc/nixos-jobserver.nix b/nixos/modules/services/misc/nixos-jobserver.nix
new file mode 100644
index 000000000000..70cc0deca99f
--- /dev/null
+++ b/nixos/modules/services/misc/nixos-jobserver.nix
@@ -0,0 +1,80 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.nixos.jobserver;
+  tokenDir = "/run/nixos-jobserver";
+  tokenFile = "${tokenDir}/tokens";
+in
+{
+  options = {
+    nixos.jobserver = {
+      enable = mkEnableOption "the global NixOS jobserver";
+
+      owner = mkOption {
+        type = types.str;
+        default = "root";
+        description = ''
+          Owner of the jobserver token file.
+        '';
+      };
+
+      group = mkOption {
+        type = types.str;
+        default = "nixbld";
+        description = ''
+          Group of the jobserver token file.
+        '';
+      };
+
+      tokens = mkOption {
+        type = types.ints.unsigned;
+        default = 0;
+        description = ''
+          Number of tokens to provide via the jobserver. Uses the number of CPUs in the
+          system when set to 0.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    nix.settings.extra-sandbox-paths = [ "/build-support/jobserver=${tokenFile}?" ];
+
+    systemd.services.nixos-jobserver = {
+      wantedBy = [ "multi-user.target" ];
+
+      path = [ pkgs.nixos-jobserver pkgs.util-linux ];
+
+      preStart = ''
+        umask 0777
+        touch ${tokenFile}
+      '';
+
+      script = ''
+        exec nixos-jobserver \
+          -t ${toString cfg.tokens} \
+          -u ${escapeShellArg cfg.owner} \
+          -g ${escapeShellArg cfg.group} \
+          ${tokenFile}
+      '';
+
+      # we explicitly *do not* kill the jobserver.
+      # doing so would cause all running builds to fail.
+      # instead we want to make the jobserver unavailable to new builds, but allow
+      # running builds to finish and the jobserver to exit once they're all done.
+      # systemd *does not* want to allow this kind of thing, so we instruct it to
+      # only kill the wrapper script. with the token file unmounted the jobserver
+      # process will exit once all builds have finished.
+      preStop = ''
+        umount ${tokenFile}
+      '';
+      serviceConfig = {
+        RuntimeDirectory = "nixos-jobserver";
+        RuntimeDirectoryMode = "700";
+        KillMode = "process";
+      };
+    };
+  };
+}
diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 61db11d9116f..7da3d430fd87 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -1032,8 +1032,8 @@ runInJobserver() {
     done
     shift
 
-    if [[ -n "$jscall" && -e /jobserver ]]; then
-        cmd=("$jscall" "${opts[@]}" /jobserver $NIX_BUILD_CORES "${cmd[@]}"
+    if [[ -n "$jscall" && -e /build-support/jobserver ]]; then
+        cmd=("$jscall" "${opts[@]}" /build-support/jobserver $NIX_BUILD_CORES "${cmd[@]}"
             ---- "${defArgs[@]}" ----)
         kind='with'
     else
