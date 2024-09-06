From: "Luca Tagliavini" <luca@teapot.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beets: make the autobpm plugin depend on librosa
Date: Fri, 06 Sep 2024 20:23:27 +0000
Message-ID: <340185.patch.de18194d1ec5@nixpkgs.nixlore.dev>
In-Reply-To: <340185@nixpkgs.nixlore.dev>
References: <340185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340185/commits/de18194d1ec5abd5f1186da885200ebbfabc998a
X-GitHub-Login: lucat1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/beets/builtin-plugins.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/audio/beets/builtin-plugins.nix b/pkgs/tools/audio/beets/builtin-plugins.nix
index ebb58191a3ca..2b9ee3bc5d03 100644
--- a/pkgs/tools/audio/beets/builtin-plugins.nix
+++ b/pkgs/tools/audio/beets/builtin-plugins.nix
@@ -128,6 +128,11 @@
     testPaths = [ ];
   };
   autobpm = {
+    propagatedBuildInputs = with python3Packages; [
+      librosa
+      # An optional dependency of librosa, needed for beets' autobpm
+      resampy
+    ];
     testPaths = [ ];
   };
   listenbrainz = {
