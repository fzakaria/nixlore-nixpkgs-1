From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] beetsPackages.extrafiles: move deprecation behind allowAliases
Date: Thu, 03 Apr 2025 14:31:02 +0000
Message-ID: <395778.patch.c29abd19e248@nixpkgs.nixlore.dev>
In-Reply-To: <395778@nixpkgs.nixlore.dev>
References: <395778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395778/commits/c29abd19e24822d9a9f4d9ec20879d0af2bdb1de
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/beets/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
index 70d3b644d692..b0d7e1a40f2b 100644
--- a/pkgs/tools/audio/beets/default.nix
+++ b/pkgs/tools/audio/beets/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   callPackage,
+  config,
   fetchFromGitHub,
   python3Packages,
   fetchpatch,
@@ -70,6 +71,6 @@ lib.makeExtensible (self: {
   alternatives = callPackage ./plugins/alternatives.nix { beets = self.beets-minimal; };
   audible = callPackage ./plugins/audible.nix { beets = self.beets-minimal; };
   copyartifacts = callPackage ./plugins/copyartifacts.nix { beets = self.beets-minimal; };
-
+} // lib.optionalAttrs config.allowAliases {
   extrafiles = throw "extrafiles is unmaintained since 2020 and broken since beets 2.0.0";
 })
