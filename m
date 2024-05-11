From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clementine: unstable-2022-04-11 -> 1.4.rc2-unstable-2024-05-12
Date: Sat, 11 May 2024 10:42:37 +0000
Message-ID: <310821.patch.5ca93445d815@nixpkgs.nixlore.dev>
In-Reply-To: <310821@nixpkgs.nixlore.dev>
References: <310821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310821/commits/5ca93445d8153526df75096966f8f7ed9719ef0b
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/clementine/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/audio/clementine/default.nix b/pkgs/applications/audio/clementine/default.nix
index e3558127a61d..7dda93b3b286 100644
--- a/pkgs/applications/audio/clementine/default.nix
+++ b/pkgs/applications/audio/clementine/default.nix
@@ -48,15 +48,16 @@ let
   withMTP = config.clementine.mtp or true;
   withCD = config.clementine.cd or true;
   withCloud = config.clementine.cloud or true;
-in mkDerivation {
+in
+mkDerivation {
   pname = "clementine";
-  version = "unstable-2022-04-11";
+  version = "1.4.rc2-unstable-2024-05-12";
 
   src = fetchFromGitHub {
     owner = "clementine-player";
     repo = "Clementine";
-    rev = "250024e117fbe5fae7c62b9c8e655d66412a6ed7";
-    sha256 = "06fcbs3wig3mh711iypyj49qm5246f7qhvgvv8brqfrd8cqyh6qf";
+    rev = "7607ddcb96e79d373c4b60d9de21f3315719c7d8";
+    sha256 = "sha256-yOG/Je6N8YEsu5AOtxOFgDl3iqb97assYMZYMSwQqqk=";
   };
 
   nativeBuildInputs = [
@@ -118,6 +119,7 @@ in mkDerivation {
   '';
 
   cmakeFlags = [
+    "-DFORCE_GIT_REVISION=1.3.1"
     "-DUSE_SYSTEM_PROJECTM=ON"
     "-DSPOTIFY_BLOB=OFF"
   ];
