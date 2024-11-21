From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zettlr: add passthru.tests.version
Date: Thu, 21 Nov 2024 04:06:44 +0000
Message-ID: <357759.patch.966d72d398fe@nixpkgs.nixlore.dev>
In-Reply-To: <357759@nixpkgs.nixlore.dev>
References: <357759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357759/commits/966d72d398fee85af28838eda550833f9c3d60d8
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/zettlr/generic.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/misc/zettlr/generic.nix b/pkgs/applications/misc/zettlr/generic.nix
index e24bc1312c54..46a21f371474 100644
--- a/pkgs/applications/misc/zettlr/generic.nix
+++ b/pkgs/applications/misc/zettlr/generic.nix
@@ -8,6 +8,8 @@
   makeWrapper,
   # command line arguments which are always set e.g ["--wayland-text-input-version=3"]
   commandLineArgs ? [ ],
+  testers,
+  zettlr,
 }:
 
 # Based on https://gist.github.com/msteen/96cb7df66a359b827497c5269ccbbf94 and joplin-desktop nixpkgs.
@@ -40,6 +42,10 @@ appimageTools.wrapType2 rec {
       --replace-fail 'Exec=AppRun' 'Exec=${pname}'
   '';
 
+  passthru.tests.version = testers.testVersion {
+    package = zettlr;
+  };
+
   meta = {
     description = "Markdown editor for writing academic texts and taking notes";
     homepage = "https://www.zettlr.com";
