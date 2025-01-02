From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] mattermost-desktop: add a simple package test
Date: Thu, 02 Jan 2025 12:02:54 +0000
Message-ID: <370210.patch.ae2526c5c4e3@nixpkgs.nixlore.dev>
In-Reply-To: <370210@nixpkgs.nixlore.dev>
References: <370210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370210/commits/ae2526c5c4e39b407efd50bed90e159feaa07e59
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mattermost-desktop/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ma/mattermost-desktop/package.nix b/pkgs/by-name/ma/mattermost-desktop/package.nix
index 2259b85aa791..c6f9c2dec4c8 100644
--- a/pkgs/by-name/ma/mattermost-desktop/package.nix
+++ b/pkgs/by-name/ma/mattermost-desktop/package.nix
@@ -4,6 +4,8 @@
   fetchurl,
   electron,
   makeWrapper,
+  testers,
+  mattermost-desktop,
 }:
 
 let
@@ -61,6 +63,14 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
+  passthru = {
+    tests.version = testers.testVersion {
+      package = mattermost-desktop;
+      # Invoking with `--version` insists on being able to write to a log file.
+      command = "env HOME=/tmp ${mattermost-desktop.meta.mainProgram} --version";
+    };
+  };
+
   meta = with lib; {
     description = "Mattermost Desktop client";
     mainProgram = "mattermost-desktop";
