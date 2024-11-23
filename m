From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] libretro: update README.md
Date: Sat, 23 Nov 2024 11:44:57 +0000
Message-ID: <358405.patch.b3cc74f3f8ea@nixpkgs.nixlore.dev>
In-Reply-To: <358405@nixpkgs.nixlore.dev>
References: <358405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358405/commits/b3cc74f3f8ea790dba2a7c8a8c15a1efc955b5e6
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/README.md | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/README.md b/pkgs/applications/emulators/libretro/README.md
index 1a1fec0ed1d1..ca494d29e8a9 100644
--- a/pkgs/applications/emulators/libretro/README.md
+++ b/pkgs/applications/emulators/libretro/README.md
@@ -8,27 +8,25 @@ packages.
 The basic steps to add a new core are:
 
 1. Add a new core using `mkLibretroCore` function (use one of the existing
-   files as an example)
+   cores as an example)
 2. Add your new core to [`default.nix`](./default.nix) file
 3. Try to build your core with `nix-build -A libretro.<core>`
 
 ## Using RetroArch with cores
 
 To create a custom RetroArch derivation with the cores you want (instead of
-using `retroarchFull` that includes all cores), you can use `.override` like
+using `retroarch-full` that includes all cores), you can use `.withCores` like
 this:
 
 ```nix
 { pkgs, ... }:
 
 let
-  retroarchWithCores = (pkgs.retroarch.override {
-    cores = with pkgs.libretro; [
-      bsnes
-      mgba
-      quicknes
-    ];
-  });
+  retroarchWithCores = (pkgs.retroarch.withCores (cores: with cores; [
+    bsnes
+    mgba
+    quicknes
+  ]));
 in
 {
   environment.systemPackages = [
@@ -36,3 +34,5 @@ in
   ];
 }
 ```
+
+For advanced customization, see `wrapRetroArch` wrapper.
