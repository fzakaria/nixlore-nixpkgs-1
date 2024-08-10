From: "Dominique Martinet" <asmadeus@codewreck.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] anki: skip flaky tests
Date: Sat, 10 Aug 2024 04:48:24 +0000
Message-ID: <333602.patch.25ab2f0fe783@nixpkgs.nixlore.dev>
In-Reply-To: <333602@nixpkgs.nixlore.dev>
References: <333602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333602/commits/25ab2f0fe783e03a25141a571cc0dbd86a251ff2
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/anki/default.nix     | 7 +++++++
 pkgs/games/anki/sync-server.nix | 7 +++++++
 2 files changed, 14 insertions(+)

diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
index 452dc77c468b..6abe8ea7c9e1 100644
--- a/pkgs/games/anki/default.nix
+++ b/pkgs/games/anki/default.nix
@@ -226,6 +226,13 @@ python3.pkgs.buildPythonApplication {
   # TODO: verify if this is still true (I can't, no mac)
   doCheck = !stdenv.isDarwin;
 
+  checkFlags = [
+    # these two tests are flaky, see https://github.com/ankitects/anki/issues/3353
+    # Also removed from anki-sync-server when removing this.
+    "--skip=media::check::test::unicode_normalization"
+    "--skip=scheduler::answering::test::state_application"
+  ];
+
   dontUseNinjaInstall = false;
   dontWrapQtApps = true;
 
diff --git a/pkgs/games/anki/sync-server.nix b/pkgs/games/anki/sync-server.nix
index 5900016c0b2b..8dc73e405afd 100644
--- a/pkgs/games/anki/sync-server.nix
+++ b/pkgs/games/anki/sync-server.nix
@@ -23,6 +23,13 @@ rustPlatform.buildRustPackage {
     "anki-sync-server"
   ];
 
+  checkFlags = [
+    # these two tests are flaky, see https://github.com/ankitects/anki/issues/3353
+    # Also removed from anki when removing this.
+    "--skip=media::check::test::unicode_normalization"
+    "--skip=scheduler::answering::test::state_application"
+  ];
+
   nativeBuildInputs = [ protobuf pkg-config ];
 
   buildInputs = [
