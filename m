From: "bricked" <git@bricked.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] librewolf: pass exact firefox version to buildMozillaMach
Date: Sun, 06 Jul 2025 14:18:47 +0000
Message-ID: <422944.patch.9fde94ef12d4@nixpkgs.nixlore.dev>
In-Reply-To: <422944@nixpkgs.nixlore.dev>
References: <422944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422944/commits/9fde94ef12d4f7653281fdfe5f356bf243fca84e
X-GitHub-Login: bricked-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, only the LibreWolf version was passed to buildMozillaMach, which
can be compared to the upstream Firefox version, but isn't equal to it. This
explicitly passes the Firefox version, so it can be used when the exact version
string is needed.
---
 pkgs/applications/networking/browsers/librewolf/default.nix | 3 ++-
 pkgs/applications/networking/browsers/librewolf/src.nix     | 1 +
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/librewolf/default.nix b/pkgs/applications/networking/browsers/librewolf/default.nix
index 0afe9f91657a..d2246fb1db4a 100644
--- a/pkgs/applications/networking/browsers/librewolf/default.nix
+++ b/pkgs/applications/networking/browsers/librewolf/default.nix
@@ -13,12 +13,13 @@ in
   pname = "librewolf";
   applicationName = "LibreWolf";
   binaryName = "librewolf";
-  version = librewolf-src.packageVersion;
   src = librewolf-src.firefox;
   requireSigning = false;
   allowAddonSideload = true;
   branding = "browser/branding/librewolf";
   inherit (librewolf-src)
+    packageVersion
+    version
     extraConfigureFlags
     extraPatches
     extraPostPatch
diff --git a/pkgs/applications/networking/browsers/librewolf/src.nix b/pkgs/applications/networking/browsers/librewolf/src.nix
index da05c980e09b..22d700e7fb65 100644
--- a/pkgs/applications/networking/browsers/librewolf/src.nix
+++ b/pkgs/applications/networking/browsers/librewolf/src.nix
@@ -8,6 +8,7 @@ let
 in
 {
   inherit (src) packageVersion;
+  version = src.firefox.version;
   source = fetchFromGitea (
     src.source
     // {
