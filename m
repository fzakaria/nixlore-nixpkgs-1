From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gradle: use pname and version in symlinkJoin
Date: Sun, 16 Feb 2025 09:06:40 +0000
Message-ID: <382521.patch.28bb35e52c65@nixpkgs.nixlore.dev>
In-Reply-To: <382521@nixpkgs.nixlore.dev>
References: <382521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382521/commits/28bb35e52c6522d67f9dc3833b9ac0f06bc556bb
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An actual `version` attribute is needed for the automatic updates to
work.
---
 pkgs/development/tools/build-managers/gradle/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index 1db388194007..3b22a9c2fedb 100644
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -259,7 +259,8 @@ rec {
         gradle = gradle-unwrapped.override args;
       in
       symlinkJoin {
-        name = "gradle-${gradle.version}";
+        pname = "gradle";
+        inherit (gradle) version;
 
         paths = [
           (makeSetupHook { name = "gradle-setup-hook"; } (concatTextFile {
