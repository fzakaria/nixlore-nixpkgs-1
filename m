From: "cy" <hi@cything.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] anki: skip flaky test
Date: Thu, 05 Dec 2024 03:14:24 +0000
Message-ID: <361951.patch.dcea948b1179@nixpkgs.nixlore.dev>
In-Reply-To: <361951@nixpkgs.nixlore.dev>
References: <361951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361951/commits/dcea948b11792e4089a25c5e142bcc7fe9c29e23
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/anki/default.nix     | 6 ++++++
 pkgs/games/anki/sync-server.nix | 6 ++++++
 2 files changed, 12 insertions(+)

diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
index 87367b4c46f8..b681d1a40359 100644
--- a/pkgs/games/anki/default.nix
+++ b/pkgs/games/anki/default.nix
@@ -226,6 +226,12 @@ python3.pkgs.buildPythonApplication {
   # TODO: verify if this is still true (I can't, no mac)
   doCheck = !stdenv.hostPlatform.isDarwin;
 
+  checkFlags = [
+    # this test is flaky, see https://github.com/ankitects/anki/issues/3619
+    # also remove from anki-sync-server when removing this
+    "--skip=deckconfig::update::test::should_keep_at_least_one_remaining_relearning_step"
+  ];
+
   dontUseNinjaInstall = false;
   dontWrapQtApps = true;
 
diff --git a/pkgs/games/anki/sync-server.nix b/pkgs/games/anki/sync-server.nix
index 0c5b7f47943c..8f924276a113 100644
--- a/pkgs/games/anki/sync-server.nix
+++ b/pkgs/games/anki/sync-server.nix
@@ -18,6 +18,12 @@ rustPlatform.buildRustPackage {
     "anki-sync-server"
   ];
 
+  checkFlags = [
+    # this test is flaky, see https://github.com/ankitects/anki/issues/3619
+    # also remove from anki when removing this
+    "--skip=deckconfig::update::test::should_keep_at_least_one_remaining_relearning_step"
+  ];
+
   nativeBuildInputs = [
     pkg-config
   ];
