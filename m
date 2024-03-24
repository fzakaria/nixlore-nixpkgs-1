From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mpdevil: 1.11.0 -> 2.0.1
Date: Sun, 24 Mar 2024 15:30:08 +0000
Message-ID: <298658.patch.5d850f39dc87@nixpkgs.nixlore.dev>
In-Reply-To: <298658@nixpkgs.nixlore.dev>
References: <298658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298658/commits/5d850f39dc8734a49483f0ec2c6255198913b1c1
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mpdevil/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/audio/mpdevil/default.nix b/pkgs/applications/audio/mpdevil/default.nix
index 9dff16959447..e0ddfa5f6fb4 100644
--- a/pkgs/applications/audio/mpdevil/default.nix
+++ b/pkgs/applications/audio/mpdevil/default.nix
@@ -1,25 +1,25 @@
 { lib, fetchFromGitHub
-, pkg-config, meson ,ninja
+, pkg-config, meson, ninja
 , python3Packages
-, gdk-pixbuf, glib, gobject-introspection, gtk3
+, gdk-pixbuf, glib, gobject-introspection, gtk4, libadwaita, desktop-file-utils
 , libnotify
 , wrapGAppsHook }:
 
 python3Packages.buildPythonApplication rec {
   pname = "mpdevil";
-  version = "1.11.0";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "SoongNoonien";
     repo = pname;
     rev = "refs/tags/v${version}";
-    sha256 = "sha256-ooNZSsVtIeueqgj9hR9OZp08qm8gGokiq8IU3U/ZV5w=";
+    sha256 = "sha256-rxHtcKbvwoOteSD3gC0uEp+3GCUFpKWoicznELVilpY=";
   };
 
   format = "other";
 
   nativeBuildInputs = [
-    glib.dev gobject-introspection gtk3 pkg-config meson ninja wrapGAppsHook
+    glib.dev gobject-introspection gtk4 pkg-config meson ninja wrapGAppsHook desktop-file-utils libadwaita
   ];
 
   buildInputs = [
