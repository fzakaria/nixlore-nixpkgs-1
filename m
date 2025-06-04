From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ocamlPackages.ffmpeg: modernized derivation - Remove `with lib;` - Changed rev to tag, and sha256 to hash - Added meta.changelog
Date: Wed, 04 Jun 2025 00:00:18 +0000
Message-ID: <413753.patch.8f93602274df@nixpkgs.nixlore.dev>
In-Reply-To: <413753@nixpkgs.nixlore.dev>
References: <413753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413753/commits/8f93602274df8f58f8313a0dc48c273210780263
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Vincent Laporte <vbgl@users.noreply.github.com>
---
 pkgs/development/ocaml-modules/ffmpeg/base.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ffmpeg/base.nix b/pkgs/development/ocaml-modules/ffmpeg/base.nix
index fa23d08c9d17..516725238eee 100644
--- a/pkgs/development/ocaml-modules/ffmpeg/base.nix
+++ b/pkgs/development/ocaml-modules/ffmpeg/base.nix
@@ -6,14 +6,17 @@ rec {
   src = fetchFromGitHub {
     owner = "savonet";
     repo = "ocaml-ffmpeg";
-    rev = "refs/tags/v${version}";
-    sha256 = "sha256-MWO8B/L/KHLuq/BIIIidsLbFwGIwt/xj+/M1zEp8Z/8=";
+    tag = "v${version}";
+    hash = "sha256-MWO8B/L/KHLuq/BIIIidsLbFwGIwt/xj+/M1zEp8Z/8=";
   };
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/savonet/ocaml-ffmpeg";
     description = "Bindings for the ffmpeg libraries";
-    license = licenses.lgpl21Only;
-    maintainers = with maintainers; [ dandellion ];
+    changelog = "https://raw.githubusercontent.com/savonet/ocaml-ffmpeg/refs/tags/${src.tag}/CHANGES";
+    license = lib.licenses.lgpl21Only;
+    maintainers = with lib.maintainers; [
+      dandellion
+    ];
   };
 }
