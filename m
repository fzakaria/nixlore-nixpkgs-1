From: "Coutinho de Souza" <dev@onemoresuza.mailer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] buildHarePackage: init
Date: Mon, 11 Mar 2024 01:05:00 +0000
Message-ID: <294881.patch.020e1e2d51fe@nixpkgs.nixlore.dev>
In-Reply-To: <294881@nixpkgs.nixlore.dev>
References: <294881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294881/commits/020e1e2d51fe3f40bc260ee3c53cf8ef3f6fa9da
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hare/build-hare-package/default.nix       | 65 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/build-support/hare/build-hare-package/default.nix

diff --git a/pkgs/build-support/hare/build-hare-package/default.nix b/pkgs/build-support/hare/build-hare-package/default.nix
new file mode 100644
index 000000000000..ac90ab14e4f3
--- /dev/null
+++ b/pkgs/build-support/hare/build-hare-package/default.nix
@@ -0,0 +1,65 @@
+{ hare, stdenv, lib }:
+# Based on php's buildComposerProject:
+# <https://github.com/NixOS/nixpkgs/blob/4e0a85752775cb57f81af602fe19cd1d39c8179f/pkgs/build-support/php/build-composer-project.nix>
+let
+  hareBuildPackageOverride = finalAttrs: previousAttrs:
+    let
+      arch = stdenv.hostPlatform.uname.processor;
+      drvHareFlags =
+        if !previousAttrs?hareFlags then [ ]
+        else
+          builtins.filter (x: !(lib.hasPrefix "-a" x))
+            previousAttrs.hareFlags;
+      hareFlags = lib.concatStringsSep " "
+        ([
+          "-q"
+          "-R"
+          "-a${arch}"
+        ] ++ drvHareFlags);
+      hareSetupPhase = ''
+        export PREFIX="$out"
+        echoCmd "PREFIX" "$PREFIX"
+        HARECACHE="$(mktemp -d)"
+        export HARECACHE
+        echoCmd "HARECACHE" "$HARECACHE"
+        export HAREFLAGS="${hareFlags}"
+        echoCmd "HAREFLAGS" "$HAREFLAGS"
+        makeFlagsArray+=(
+          PREFIX="$PREFIX"
+          HARECACHE="$HARECACHE"
+          HAREFLAGS="${hareFlags}"
+        )
+      '';
+      prePhases = [ "hareSetupPhase" ];
+      nativeBuildInputs' = previousAttrs.nativeBuildInputs or [ ];
+      meta' = previousAttrs.meta or { };
+      # Warnings.
+      isArchSetByDrv = lib.any (x: (lib.hasPrefix "-a" x)) previousAttrs.hareFlags or [ ];
+      archSetByDrvMsg = "`-a` hare flag ignored; using `${arch}` (`stdenv.hostPlatform.uname.processor`) instead";
+      isHareOnNativeBuildInputs = lib.any (x: x.pname or "" == "hare") nativeBuildInputs';
+      hareOnNativeBuildInputsMsg = "`hare` is already added to `nativeBuildInputs`";
+      isMetaPlatformsSet = meta'?platforms;
+      metaPlatformsSetMsg = "`platforms` ignored; using `{ inherit (hare.meta) platforms; }`";
+      isMetaBadPlatformsSet = meta'?badPlatforms;
+      metaBadPlatformsSetMsg = "`badPlatforms` ignored; using `{ inherit (hare.meta) badPlatforms; }`";
+    in
+    lib.warnIf
+      isArchSetByDrv
+      archSetByDrvMsg
+      lib.warnIf
+      isHareOnNativeBuildInputs
+      hareOnNativeBuildInputsMsg
+      lib.warnIf
+      isMetaPlatformsSet
+      metaPlatformsSetMsg
+      lib.warnIf
+      isMetaBadPlatformsSet
+      metaBadPlatformsSetMsg
+
+      previousAttrs // {
+      inherit hareSetupPhase prePhases;
+      nativeBuildInputs = nativeBuildInputs' ++ [ hare ];
+      meta = meta' // { inherit (hare.meta) platforms badPlatforms; };
+    };
+in
+args: (stdenv.mkDerivation args).overrideAttrs hareBuildPackageOverride
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac27774ea319..902620acfc3b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25622,6 +25622,10 @@ with pkgs;
 
   leaps = callPackage ../development/tools/leaps { };
 
+  ### DEVELOPMENT / HARE
+
+  buildHarePackage = callPackage ../build-support/hare/build-hare-package { };
+
   ### DEVELOPMENT / JAVA MODULES
 
   javaPackages = recurseIntoAttrs (callPackage ./java-packages.nix { });
