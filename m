From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yarn-berry: fix and enable strictDeps
Date: Mon, 28 Apr 2025 07:01:42 +0000
Message-ID: <402461.patch.c804c4f302b8@nixpkgs.nixlore.dev>
In-Reply-To: <402461@nixpkgs.nixlore.dev>
References: <402461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402461/commits/c804c4f302b8b13a6c89de369eea6eb4808d6416
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yarn-berry/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ya/yarn-berry/package.nix b/pkgs/by-name/ya/yarn-berry/package.nix
index 1152e50477cb..3f71afbb4cee 100644
--- a/pkgs/by-name/ya/yarn-berry/package.nix
+++ b/pkgs/by-name/ya/yarn-berry/package.nix
@@ -32,9 +32,12 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
+    nodejs
     yarn
   ];
 
+  strictDeps = true;
+
   dontConfigure = true;
 
   buildPhase = ''
