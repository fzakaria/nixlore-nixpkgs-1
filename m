From: "cy" <hi@cything.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] anki: enable tests that are now fixed
Date: Thu, 05 Dec 2024 03:14:23 +0000
Message-ID: <361951.patch.7f4bcf7c815a@nixpkgs.nixlore.dev>
In-Reply-To: <361951@nixpkgs.nixlore.dev>
References: <361951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361951/commits/7f4bcf7c815a2153962a08f4f7df77ded5b616fe
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/anki/default.nix     | 7 -------
 pkgs/games/anki/sync-server.nix | 7 -------
 2 files changed, 14 deletions(-)

diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
index 8464483eb536..87367b4c46f8 100644
--- a/pkgs/games/anki/default.nix
+++ b/pkgs/games/anki/default.nix
@@ -226,13 +226,6 @@ python3.pkgs.buildPythonApplication {
   # TODO: verify if this is still true (I can't, no mac)
   doCheck = !stdenv.hostPlatform.isDarwin;
 
-  checkFlags = [
-    # these two tests are flaky, see https://github.com/ankitects/anki/issues/3353
-    # Also removed from anki-sync-server when removing this.
-    "--skip=media::check::test::unicode_normalization"
-    "--skip=scheduler::answering::test::state_application"
-  ];
-
   dontUseNinjaInstall = false;
   dontWrapQtApps = true;
 
diff --git a/pkgs/games/anki/sync-server.nix b/pkgs/games/anki/sync-server.nix
index a68e615c3d91..0c5b7f47943c 100644
--- a/pkgs/games/anki/sync-server.nix
+++ b/pkgs/games/anki/sync-server.nix
@@ -18,13 +18,6 @@ rustPlatform.buildRustPackage {
     "anki-sync-server"
   ];
 
-  checkFlags = [
-    # these two tests are flaky, see https://github.com/ankitects/anki/issues/3353
-    # Also removed from anki when removing this.
-    "--skip=media::check::test::unicode_normalization"
-    "--skip=scheduler::answering::test::state_application"
-  ];
-
   nativeBuildInputs = [
     pkg-config
   ];
