From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openscad: fix build
Date: Fri, 27 Dec 2024 03:25:00 +0000
Message-ID: <368477.patch.16bb36efd96e@nixpkgs.nixlore.dev>
In-Reply-To: <368477@nixpkgs.nixlore.dev>
References: <368477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368477/commits/16bb36efd96e67bd2404090dbc75c1352a543d7d
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/openscad/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/graphics/openscad/default.nix b/pkgs/applications/graphics/openscad/default.nix
index 9299811de9ce..a3f11641ed4d 100644
--- a/pkgs/applications/graphics/openscad/default.nix
+++ b/pkgs/applications/graphics/openscad/default.nix
@@ -64,6 +64,11 @@ mkDerivation rec {
     })
   ];
 
+  postPatch = ''
+    substituteInPlace src/FileModule.cc \
+      --replace-fail 'fs::is_regular' 'fs::is_regular_file'
+  '';
+
   nativeBuildInputs = [
     bison
     flex
