From: "Hugo Lageneste" <hugo.lageneste@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oh-my-fish: revert part of #269493
Date: Mon, 18 Mar 2024 17:11:08 +0000
Message-ID: <296959.patch.62322ebbbeda@nixpkgs.nixlore.dev>
In-Reply-To: <296959@nixpkgs.nixlore.dev>
References: <296959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296959/commits/62322ebbbeda99b40cc666b3deda766682ad81c1
X-GitHub-Login: hugolgst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wasn't building anymore because $out was referenced from the omf-install
script
---
 pkgs/by-name/oh/oh-my-fish/omf-install |  6 ------
 pkgs/by-name/oh/oh-my-fish/package.nix | 13 +++++++------
 2 files changed, 7 insertions(+), 12 deletions(-)
 delete mode 100644 pkgs/by-name/oh/oh-my-fish/omf-install

diff --git a/pkgs/by-name/oh/oh-my-fish/omf-install b/pkgs/by-name/oh/oh-my-fish/omf-install
deleted file mode 100644
index 0b8be218e38a..000000000000
--- a/pkgs/by-name/oh/oh-my-fish/omf-install
+++ /dev/null
@@ -1,6 +0,0 @@
-#!@runtimeShell@
-
-@fish@/bin/fish \
-    @OMF@/share/oh-my-fish/bin/install \
-    --noninteractive \
-    --offline=@OMF@/share/oh-my-fish
diff --git a/pkgs/by-name/oh/oh-my-fish/package.nix b/pkgs/by-name/oh/oh-my-fish/package.nix
index ff6d0a69b321..14b85733c236 100644
--- a/pkgs/by-name/oh/oh-my-fish/package.nix
+++ b/pkgs/by-name/oh/oh-my-fish/package.nix
@@ -36,12 +36,13 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -pv $out/bin $out/share/oh-my-fish
     cp -vr * $out/share/oh-my-fish
 
-    cp -v ${substituteAll {
-      name = "omf-install";
-      src = ./omf-install;
-      OMF = placeholder "out";
-      inherit fish runtimeShell;
-    }} $out/bin/omf-install
+    cat << EOF > $out/bin/omf-install
+    #!${runtimeShell}
+    ${fish}/bin/fish \\
+      $out/share/oh-my-fish/bin/install \\
+      --noninteractive \\
+      --offline=$out/share/oh-my-fish
+    EOF
 
     chmod +x $out/bin/omf-install
     cat $out/bin/omf-install
