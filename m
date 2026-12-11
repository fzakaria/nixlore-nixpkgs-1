From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] blobby: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:02:34 +0000
Message-ID: <600992.patch.71f6e220cb94@nixpkgs.nixlore.dev>
In-Reply-To: <600992@nixpkgs.nixlore.dev>
References: <600992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600992/commits/71f6e220cb9470c84a65fc11802d465a18819d27
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blobby/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bl/blobby/package.nix b/pkgs/by-name/bl/blobby/package.nix
index ceb650d1daba..dde55fbdf4f2 100644
--- a/pkgs/by-name/bl/blobby/package.nix
+++ b/pkgs/by-name/bl/blobby/package.nix
@@ -26,6 +26,9 @@ stdenv.mkDerivation {
     sha256 = "sha256-0e1YOwHX2x/snkyH1qeQowJr1YGdExstUoCBOhG1kBU=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -46,7 +49,10 @@ stdenv.mkDerivation {
   postInstall = ''
     cp ../data/Icon.bmp "$out/share/blobby/"
     mv "$out/bin"/blobby{,.bin}
-    substituteAll "${./blobby.sh}" "$out/bin/blobby"
+    substitute "${./blobby.sh}" "$out/bin/blobby" \
+      --subst-var shell \
+      --subst-var out \
+      --subst-var unzip
     chmod a+x "$out/bin/blobby"
   '';
 
