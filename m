From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zynaddsubfx: use alternative patch for fixing banks across updates
Date: Tue, 30 Jul 2024 19:02:37 +0000
Message-ID: <331141.patch.7e9368eb395d@nixpkgs.nixlore.dev>
In-Reply-To: <331141@nixpkgs.nixlore.dev>
References: <331141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331141/commits/7e9368eb395ddfb988d4024e57d15f80a5c25a62
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/zynaddsubfx/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/zynaddsubfx/default.nix b/pkgs/applications/audio/zynaddsubfx/default.nix
index 728b8dea2470..6f5512d4fa33 100644
--- a/pkgs/applications/audio/zynaddsubfx/default.nix
+++ b/pkgs/applications/audio/zynaddsubfx/default.nix
@@ -71,10 +71,10 @@ in stdenv.mkDerivation rec {
   outputs = [ "out" "doc" ];
 
   patches = [
-    # Hardcode system installed banks & presets
+    # Lazily expand ZYN_DATADIR to fix builtin banks across updates
     (fetchpatch {
-      url = "https://patch-diff.githubusercontent.com/raw/zynaddsubfx/zynaddsubfx/pull/295.patch";
-      hash = "sha256-UN62i9/JBs7uWTmHDKk3lkAxUXsVmIs6+6avOcL1NBg=";
+      url = "https://github.com/zynaddsubfx/zynaddsubfx/commit/853aa03f4f92a180b870fa62a04685d12fca55a7.patch";
+      hash = "sha256-4BsRZ9keeqKopr6lCQJznaZ3qWuMgD1/mCrdMiskusg=";
     })
   ];
 
