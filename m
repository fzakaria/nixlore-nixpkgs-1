From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] spek: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:36:02 +0000
Message-ID: <601018.patch.1a02ef0cd212@nixpkgs.nixlore.dev>
In-Reply-To: <601018@nixpkgs.nixlore.dev>
References: <601018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601018/commits/1a02ef0cd2125c99599269e8367de83ec95b3444
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spek/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sp/spek/package.nix b/pkgs/by-name/sp/spek/package.nix
index 735242cd96f4..461c0f1f64d3 100644
--- a/pkgs/by-name/sp/spek/package.nix
+++ b/pkgs/by-name/sp/spek/package.nix
@@ -28,11 +28,15 @@ stdenv.mkDerivation (finalAttrs: {
     ./ffmpeg8-compat.patch
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
     intltool
     pkg-config
     wrapGAppsHook3
+    wxwidgets_3_2 # AM_PATH_WXCONFIG
   ];
 
   buildInputs = [
