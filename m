From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] sm64ex-coop: drop
Date: Sun, 15 Dec 2024 19:39:03 +0000
Message-ID: <365424.patch.41d526828f23@nixpkgs.nixlore.dev>
In-Reply-To: <365424@nixpkgs.nixlore.dev>
References: <365424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365424/commits/41d526828f23ca7769e32d66d435bf6bd7a1b58f
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2505.section.md   |  2 +
 pkgs/games/sm64ex/coop.nix                    | 38 -------------------
 pkgs/games/sm64ex/default.nix                 |  2 -
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  4 --
 5 files changed, 3 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/games/sm64ex/coop.nix

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 595b6af0e339..0827016a372d 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -90,6 +90,8 @@
 
 - `fluxus` has been removed, as it depends on `racket_7_9` and had no updates in 9 years.
 
+- `sm64ex-coop` has been removed as it was archived upstream. Consider migrating to `sm64coopdx`.
+
 - `renovate` was updated to v39. See the [upstream release notes](https://docs.renovatebot.com/release-notes-for-major-versions/#version-39) for breaking changes.
   Like upstream's docker images, renovate now runs on NodeJS 22.
 
diff --git a/pkgs/games/sm64ex/coop.nix b/pkgs/games/sm64ex/coop.nix
deleted file mode 100644
index f1a01664f7dc..000000000000
--- a/pkgs/games/sm64ex/coop.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  callPackage,
-  fetchFromGitHub,
-  autoPatchelfHook,
-  zlib,
-  stdenvNoCC,
-}:
-
-callPackage ./generic.nix {
-  pname = "sm64ex-coop";
-  version = "unstable-2023-02-22";
-
-  src = fetchFromGitHub {
-    owner = "djoslin0";
-    repo = "sm64ex-coop";
-    rev = "8746a503086793c87860daadfaeaaf0a31b2d6cf";
-    sha256 = "sha256-iwJsq0FN9npxveIoMiB7zL5j1V72IExtEpzGj6lwLXQ=";
-  };
-
-  extraNativeBuildInputs = [ autoPatchelfHook ];
-
-  extraBuildInputs = [ zlib ];
-
-  postInstall =
-    let
-      sharedLib = stdenvNoCC.hostPlatform.extensions.sharedLibrary;
-    in
-    ''
-      mkdir -p $out/lib
-      cp $src/lib/bass/libbass{,_fx}${sharedLib} $out/lib
-      cp $src/lib/discordsdk/libdiscord_game_sdk${sharedLib} $out/lib
-    '';
-
-  extraMeta = {
-    homepage = "https://github.com/djoslin0/sm64ex-coop";
-    description = "Super Mario 64 online co-op mod, forked from sm64ex";
-  };
-}
diff --git a/pkgs/games/sm64ex/default.nix b/pkgs/games/sm64ex/default.nix
index def730c90f77..4ba3f74c50b8 100644
--- a/pkgs/games/sm64ex/default.nix
+++ b/pkgs/games/sm64ex/default.nix
@@ -6,7 +6,5 @@
 
 {
   sm64ex = callPackage ./sm64ex.nix { inherit _60fps; };
-
-  sm64ex-coop = callPackage ./coop.nix { };
 }
 .${branch}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 0090e579371e..22b280022522 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1173,6 +1173,7 @@ mapAliases {
   SkypeExport = skypeexport; # Added 2024-06-12
   slack-dark = throw "'slack-dark' has been renamed to/replaced by 'slack'"; # Converted to throw 2024-10-17
   slurm-llnl = slurm; # renamed July 2017
+  sm64ex-coop = throw "'sm64ex-coop' was removed as it was archived upstream. Consider migrating to 'sm64coopdx'"; # added 2024-11-23
   snapTools = throw "snapTools was removed because makeSnap produced broken snaps and it was the only function in snapTools. See https://github.com/NixOS/nixpkgs/issues/100618 for more details."; # 2024-03-04;
   soldat-unstable = opensoldat; # Added 2022-07-02
   soundOfSorting = sound-of-sorting; # Added 2023-07-07
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a75f2b915919..002bd843d7bc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16544,10 +16544,6 @@ with pkgs;
     branch = "sm64ex";
   };
 
-  sm64ex-coop = callPackage ../games/sm64ex {
-    branch = "sm64ex-coop";
-  };
-
   amoeba = callPackage ../games/amoeba { };
   amoeba-data = callPackage ../games/amoeba/data.nix { };
 
