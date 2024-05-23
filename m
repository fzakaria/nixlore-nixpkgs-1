From: "antares" <antares@alyr.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix haruna crash at start
Date: Thu, 23 May 2024 17:54:15 +0000
Message-ID: <314042.patch.6da199251212@nixpkgs.nixlore.dev>
In-Reply-To: <314042@nixpkgs.nixlore.dev>
References: <314042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314042/commits/6da1992512124d001dfb11dee5ff8dafa81dfa8d
X-GitHub-Login: Antares0982
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/haruna/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/video/haruna/default.nix b/pkgs/applications/video/haruna/default.nix
index 533048d25b1d..77650d348068 100644
--- a/pkgs/applications/video/haruna/default.nix
+++ b/pkgs/applications/video/haruna/default.nix
@@ -1,4 +1,5 @@
 { lib
+, pkgs
 , stdenv
 , fetchFromGitLab
 , breeze-icons
@@ -40,6 +41,11 @@ stdenv.mkDerivation rec {
       --replace '"yt-dlp"' '"${lib.getExe yt-dlp}"'
   '';
 
+  postFixup = ''
+    wrapProgram $out/bin/haruna \
+      --set LD_PRELOAD "${pkgs.vulkan-loader}/lib/libvulkan.so"
+  '';
+
   buildInputs = [
     breeze-icons
     breeze
