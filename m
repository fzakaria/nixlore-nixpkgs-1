From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] dokieli: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 00:12:56 +0000
Message-ID: <601092.patch.5a6b8e934774@nixpkgs.nixlore.dev>
In-Reply-To: <601092@nixpkgs.nixlore.dev>
References: <601092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601092/commits/5a6b8e934774dd7d2b45407950ea90ed01504892
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dokieli/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/do/dokieli/package.nix b/pkgs/by-name/do/dokieli/package.nix
index 5988b7b288d0..4ba883a4fc15 100644
--- a/pkgs/by-name/do/dokieli/package.nix
+++ b/pkgs/by-name/do/dokieli/package.nix
@@ -10,6 +10,7 @@
   stdenv,
   xsel,
   yarn-berry_4,
+  bashNonInteractive,
 }:
 let
   yarn-berry = yarn-berry_4;
@@ -59,12 +60,19 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     makeWrapper
     yarn-berry
     yarn-berry.yarnBerryConfigHook
   ];
 
+  buildInputs = [
+    bashNonInteractive # Shebang of scripts/package-extension.sh
+  ];
+
   postFixup = ''
     makeWrapper ${lib.getExe serve} $out/bin/dokieli \
       --prefix PATH : ${lib.makeBinPath [ xsel ]} \
