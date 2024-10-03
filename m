From: "Marvin Dostal" <maffinmaffinmaffinmaffin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ardour: add lv2 path env var
Date: Thu, 03 Oct 2024 10:56:42 +0000
Message-ID: <346137.patch.000a155aef91@nixpkgs.nixlore.dev>
In-Reply-To: <346137@nixpkgs.nixlore.dev>
References: <346137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346137/commits/000a155aef9195b70ac47edd5010a23703de1d63
X-GitHub-Login: datMaffin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/ardour/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/ardour/default.nix b/pkgs/applications/audio/ardour/default.nix
index bb969408bac1..5bf04eff723d 100644
--- a/pkgs/applications/audio/ardour/default.nix
+++ b/pkgs/applications/audio/ardour/default.nix
@@ -193,8 +193,10 @@ stdenv.mkDerivation rec {
     cp -rp "${bundledContent}"/* "$out/share/ardour${lib.versions.major version}/media"
   '' + lib.optionalString videoSupport ''
     # `harvid` and `xjadeo` must be accessible in `PATH` for video to work.
+    # Add LV2_PATH with the NixOS location to where to find installed LV2 plugins
     wrapProgram "$out/bin/ardour${lib.versions.major version}" \
-      --prefix PATH : "${lib.makeBinPath [ harvid xjadeo ]}"
+      --prefix PATH : "${lib.makeBinPath [ harvid xjadeo ]}" \
+      --prefix LV2_PATH : "/run/current-system/sw/lib/lv2/"
   '';
 
   LINKFLAGS = "-lpthread";
