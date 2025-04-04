From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Tweak getting Java major version
Date: Fri, 04 Apr 2025 08:49:04 +0000
Message-ID: <395965.patch.2d72e0e3ee5e@nixpkgs.nixlore.dev>
In-Reply-To: <395965@nixpkgs.nixlore.dev>
References: <395965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395965/commits/2d72e0e3ee5ef4b7b978e353cc59b45eabf7b12a
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Olli Helenius <liff@iki.fi>
---
 pkgs/development/tools/build-managers/gradle/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index 2540f210d423..d8a277b57e23 100644
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -288,7 +288,7 @@ rec {
             tests = {
               toolchains =
                 let
-                  javaVersion = lib.substring 0 2 (lib.getVersion jdk23);
+                  javaVersion = lib.versions.major (lib.getVersion jdk23);
                 in
                 runCommand "detects-toolchains-from-nix-env"
                   {
