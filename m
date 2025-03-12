From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] flashprog: Drop superfluous cd command
Date: Wed, 12 Mar 2025 20:13:29 +0000
Message-ID: <389346.patch.8892e836f2a0@nixpkgs.nixlore.dev>
In-Reply-To: <389346@nixpkgs.nixlore.dev>
References: <389346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389346/commits/8892e836f2a0f5429298b29bf8626afcfe364a56
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/fl/flashprog/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flashprog/package.nix b/pkgs/by-name/fl/flashprog/package.nix
index 2a7bedf69ba0..c438b3d4f328 100644
--- a/pkgs/by-name/fl/flashprog/package.nix
+++ b/pkgs/by-name/fl/flashprog/package.nix
@@ -47,8 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     ];
 
   postInstall = ''
-    cd "$src"
-    install -Dm644 util/50-flashprog.rules "$out/lib/udev/rules.d/50-flashprog.rules"
+    install -Dm644 ../util/50-flashprog.rules "$out/lib/udev/rules.d/50-flashprog.rules"
   '';
 
   passthru.updateScript = gitUpdater {
