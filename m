From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sayonara: 1.7.0-stable3 -> 1.10.0-stable1
Date: Tue, 30 Jan 2024 22:59:19 +0000
Message-ID: <285110.patch.2ca7d794ac88@nixpkgs.nixlore.dev>
In-Reply-To: <285110@nixpkgs.nixlore.dev>
References: <285110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285110/commits/2ca7d794ac886276608bfab445be86ea9c746384
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/sayonara/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/sayonara/default.nix b/pkgs/applications/audio/sayonara/default.nix
index eef3c083b5a1..e937cd6ea779 100644
--- a/pkgs/applications/audio/sayonara/default.nix
+++ b/pkgs/applications/audio/sayonara/default.nix
@@ -22,15 +22,21 @@ let
 in
 mkDerivation rec {
   pname = "sayonara";
-  version = "1.7.0-stable3";
+  version = "1.10.0-stable1";
 
   src = fetchFromGitLab {
     owner = "luciocarreras";
     repo = "sayonara-player";
     rev = version;
-    hash = "sha256-tJ/8tGNkmTwWRCpPy/h85SP/6QDAgcaKWJdM5MSAXJw=";
+    hash = "sha256-ZcuWe1dsLJS4/nLXSSKB7wzPU9COFyE4vPSwZIo0bgI=";
   };
 
+  # error: no matching function for call to 'max'
+  postPatch = ''
+    substituteInPlace src/Components/Playlist/PlaylistModifiers.cpp \
+      --replace-fail "std::max" "std::max<MilliSeconds>"
+  '';
+
   nativeBuildInputs = [ cmake ninja pkg-config qttools ];
 
   buildInputs = [
