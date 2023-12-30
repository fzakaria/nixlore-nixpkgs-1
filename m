From: "Et7f3" <cadeaudeelie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] beam.packages: DRY
Date: Sat, 30 Dec 2023 00:48:35 +0000
Message-ID: <277636.patch.7ce1c7972033@nixpkgs.nixlore.dev>
In-Reply-To: <277636@nixpkgs.nixlore.dev>
References: <277636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277636/commits/7ce1c79720335183cc67c0d51e62cd8019db99af
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/beam-packages.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/top-level/beam-packages.nix b/pkgs/top-level/beam-packages.nix
index 06015d614e20..7ed0f2c65c5e 100644
--- a/pkgs/top-level/beam-packages.nix
+++ b/pkgs/top-level/beam-packages.nix
@@ -12,8 +12,10 @@
 let
   self = beam;
 
+  versionAvailables = [ "25" "26" "24" ];
+
   # Aliases added 2023-03-21
-  versionLoop = f: lib.lists.foldr (version: acc: (f version) // acc) { } [ "26" "25" "24" ];
+  versionLoop = f: lib.lists.foldr (version: acc: (f version) // acc) { } versionAvailables;
 
   interpretersAliases = versionLoop (version: {
     "erlangR${version}" = self.interpreters."erlang_${version}";
@@ -24,12 +26,14 @@ let
 
   packagesAliases = versionLoop (version: { "erlangR${version}" = self.packages."erlang_${version}"; });
 
+  packages = versionLoop (version: { "erlang_${version}" = self.packagesWith interpretersAliases."erlangR${version}"; });
+
 in
 
 {
   beamLib = callPackage ../development/beam-modules/lib.nix { };
 
-  latestVersion = "erlang_25";
+  latestVersion = "erlang_${lib.lists.head versionAvailables}";
 
   # Each
   interpreters = {
@@ -96,11 +100,7 @@ in
   # appropriate Erlang/OTP version.
   packages = {
     erlang = self.packages.${self.latestVersion};
-
-    erlang_26 = self.packagesWith self.interpreters.erlang_26;
-    erlang_25 = self.packagesWith self.interpreters.erlang_25;
-    erlang_24 = self.packagesWith self.interpreters.erlang_24;
-  } // packagesAliases;
+  } // packagesAliases // packages;
 
   __attrsFailEvaluation = true;
 }
