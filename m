From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] emilua: expose sitePackages
Date: Thu, 05 Sep 2024 20:24:30 +0000
Message-ID: <339898.patch.a5122b101010@nixpkgs.nixlore.dev>
In-Reply-To: <339898@nixpkgs.nixlore.dev>
References: <339898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339898/commits/a5122b101010d2608a333908a454c66656828d81
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/development/interpreters/emilua/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/interpreters/emilua/default.nix b/pkgs/development/interpreters/emilua/default.nix
index 72f8f5353652..caf54788f440 100644
--- a/pkgs/development/interpreters/emilua/default.nix
+++ b/pkgs/development/interpreters/emilua/default.nix
@@ -48,14 +48,14 @@ let
     '';
   };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (self: {
   pname = "emilua";
   version = "0.10.1";
 
   src = fetchFromGitLab {
     owner = "emilua";
     repo = "emilua";
-    rev = "v${version}";
+    rev = "v${self.version}";
     hash = "sha256-D6XKXik9nWQ6t6EF6dLbRGB60iFbPUM8/H8iFAz1QlE=";
   };
 
@@ -107,7 +107,10 @@ stdenv.mkDerivation rec {
     "--no-suite" "libpsx"
   ];
 
-  passthru.updateScript = gitUpdater {rev-prefix = "v";};
+  passthru = {
+    updateScript = gitUpdater {rev-prefix = "v";};
+    sitePackages = "lib/emilua-${(lib.concatStringsSep "." (lib.take 2 (lib.splitVersion self.version)))}";
+  };
 
   meta = with lib; {
     description = "Lua execution engine";
@@ -117,4 +120,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ manipuladordedados ];
     platforms = platforms.linux;
   };
-}
+})
