From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] composefs: use substituteInPlace
Date: Mon, 16 Sep 2024 16:51:58 +0000
Message-ID: <342351.patch.120879bddd59@nixpkgs.nixlore.dev>
In-Reply-To: <342351@nixpkgs.nixlore.dev>
References: <342351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342351/commits/120879bddd591793a6682292fb711b08c2f1794a
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://github.com/NixOS/nixpkgs/pull/335383#discussion_r1742657084
---
 pkgs/by-name/co/composefs/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/composefs/package.nix b/pkgs/by-name/co/composefs/package.nix
index 2fa656ba5151..6ddfd98bc777 100644
--- a/pkgs/by-name/co/composefs/package.nix
+++ b/pkgs/by-name/co/composefs/package.nix
@@ -38,7 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
   outputs = [ "out" "lib" "dev" ];
 
   postPatch = lib.optionalString installExperimentalTools ''
-    sed -i "s/install : false/install : true/g" tools/meson.build
+    substituteInPlace tools/meson.build \
+      --replace-fail "install : false" "install : true"
   '';
 
   nativeBuildInputs = [ meson ninja go-md2man pkg-config ];
