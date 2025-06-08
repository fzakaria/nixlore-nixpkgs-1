From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] lima, lima-additional-guestagents: clarify pkg relation in longDescription
Date: Sun, 08 Jun 2025 19:21:36 +0000
Message-ID: <415093.patch.b1a45ed21275@nixpkgs.nixlore.dev>
In-Reply-To: <415093@nixpkgs.nixlore.dev>
References: <415093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415093/commits/b1a45ed21275df4f4fd604ce9c0f45712d04eea4
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lima-additional-guestagents/package.nix | 4 ++++
 pkgs/by-name/li/lima/package.nix                        | 3 +++
 2 files changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/lima-additional-guestagents/package.nix b/pkgs/by-name/li/lima-additional-guestagents/package.nix
index 6f074a7fbe66..c849b68317e5 100644
--- a/pkgs/by-name/li/lima-additional-guestagents/package.nix
+++ b/pkgs/by-name/li/lima-additional-guestagents/package.nix
@@ -68,6 +68,10 @@ buildGoModule (finalAttrs: {
   meta = {
     homepage = "https://github.com/lima-vm/lima";
     description = "Lima Guest Agents for emulating non-native architectures";
+    longDescription = ''
+      Use this package only for a guest with a different architecture than the host.
+      This package requires "lima" to be available.
+    '';
     changelog = "https://github.com/lima-vm/lima/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
diff --git a/pkgs/by-name/li/lima/package.nix b/pkgs/by-name/li/lima/package.nix
index ec68139fa435..804edcd56d45 100644
--- a/pkgs/by-name/li/lima/package.nix
+++ b/pkgs/by-name/li/lima/package.nix
@@ -116,6 +116,9 @@ buildGoModule (finalAttrs: {
   meta = {
     homepage = "https://github.com/lima-vm/lima";
     description = "Linux virtual machines with automatic file sharing and port forwarding";
+    longDescription = ''
+      Guest agents for non-native architectures are in the "lima-additional-guestagents" package.
+    '';
     changelog = "https://github.com/lima-vm/lima/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
