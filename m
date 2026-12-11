From: "Ole" <106068315+MrGBear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] summon: inline dependency patch
Date: Fri, 11 Dec 2026 12:17:37 +0000
Message-ID: <600764.patch.d49d53beee74@nixpkgs.nixlore.dev>
In-Reply-To: <600764@nixpkgs.nixlore.dev>
References: <600764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600764/commits/d49d53beee74b9649d9f553f43cbfcbd46e24d28
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f0d5b871f755aec5de057c350cd52256394e9367)
---
 pkgs/by-name/su/summon/fix-go-mod.patch | 12 ------------
 pkgs/by-name/su/summon/package.nix      |  8 +++++++-
 2 files changed, 7 insertions(+), 13 deletions(-)
 delete mode 100644 pkgs/by-name/su/summon/fix-go-mod.patch

diff --git a/pkgs/by-name/su/summon/fix-go-mod.patch b/pkgs/by-name/su/summon/fix-go-mod.patch
deleted file mode 100644
index 8af4e2015eb3..000000000000
--- a/pkgs/by-name/su/summon/fix-go-mod.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-Remove the floating SDK override so dependency resolution uses the version
-already declared in go.mod.
-
-diff --git a/go.mod b/go.mod
---- a/go.mod
-+++ b/go.mod
-@@ -40,5 +40 @@
- )
--
--// Automated release process replaces
--// DO NOT EDIT: CHANGES TO THE 3 BELOW LINES WILL BREAK AUTOMATED RELEASES
--replace github.com/cyberark/conjur-api-go => github.com/cyberark/conjur-api-go latest
diff --git a/pkgs/by-name/su/summon/package.nix b/pkgs/by-name/su/summon/package.nix
index e1b216033bde..8cee40273569 100644
--- a/pkgs/by-name/su/summon/package.nix
+++ b/pkgs/by-name/su/summon/package.nix
@@ -20,7 +20,13 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ "cmd" ];
 
-  patches = [ ./fix-go-mod.patch ];
+  postPatch = ''
+    # Use the declared SDK version instead of forcing latest
+    substituteInPlace go.mod \
+      --replace-fail \
+      'replace github.com/cyberark/conjur-api-go => github.com/cyberark/conjur-api-go latest' \
+      ""
+  '';
 
   ldflags = [
     "-X github.com/cyberark/summon/pkg/version.Version=${finalAttrs.version}"
