From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] alsa-utils: disable udev rules output
Date: Wed, 21 May 2025 22:17:04 +0000
Message-ID: <409564.patch.99a82a9b826a@nixpkgs.nixlore.dev>
In-Reply-To: <409564@nixpkgs.nixlore.dev>
References: <409564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409564/commits/99a82a9b826a6ce30481863b2bb859ec8e1e0599
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The udev rules are somewhat broken, with the goto targets just missing.
NixOS has its own set of alsa rules files, so just remove the broken rules here.

```
  $ udevadm verify --no-style /nix/store/xwwigrmbdipf38j6b9d4wjvrg5n42iq0-alsa-utils-1.2.13/lib/udev/rules.d/90-alsa-restore.rules
  /nix/store/xwwigrmbdipf38j6b9d4wjvrg5n42iq0-alsa-utils-1.2.13/lib/udev/rules.d/90-alsa-restore.rules:16 GOTO="alsa_restore_std" has no matching label, ignoring.
  /nix/store/xwwigrmbdipf38j6b9d4wjvrg5n42iq0-alsa-utils-1.2.13/lib/udev/rules.d/90-alsa-restore.rules:16 The line has no effect any more, dropping.
  /nix/store/xwwigrmbdipf38j6b9d4wjvrg5n42iq0-alsa-utils-1.2.13/lib/udev/rules.d/90-alsa-restore.rules:20 GOTO="alsa_restore_std" has no matching label, ignoring.
  /nix/store/xwwigrmbdipf38j6b9d4wjvrg5n42iq0-alsa-utils-1.2.13/lib/udev/rules.d/90-alsa-restore.rules:20 The line has no effect any more, dropping.
  /nix/store/xwwigrmbdipf38j6b9d4wjvrg5n42iq0-alsa-utils-1.2.13/lib/udev/rules.d/90-alsa-restore.rules: udev rules check failed.

  1 udev rules files have been checked.
    Success: 0
    Fail:    1
```
---
 pkgs/by-name/al/alsa-utils/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/al/alsa-utils/package.nix b/pkgs/by-name/al/alsa-utils/package.nix
index f85f379380de..436ab9438579 100644
--- a/pkgs/by-name/al/alsa-utils/package.nix
+++ b/pkgs/by-name/al/alsa-utils/package.nix
@@ -67,6 +67,12 @@ stdenv.mkDerivation rec {
     wrapProgram $out/bin/aplay --set-default ALSA_PLUGIN_DIR ${plugin-dir}
   '';
 
+  postInstall = ''
+    # udev rules are super broken, violating `udevadm verify` in various creative ways.
+    # NixOS has its own set of alsa udev rules, we can just delete the udev rules for this package
+    rm -rf $out/lib/udev
+  '';
+
   passthru.updateScript = directoryListingUpdater {
     url = "https://www.alsa-project.org/files/pub/utils/";
   };
