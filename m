From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] oh-my-fish: patch to fixup permissions during installation
Date: Thu, 23 Nov 2023 20:21:09 +0000
Message-ID: <269493.patch.ab9f0c55e104@nixpkgs.nixlore.dev>
In-Reply-To: <269493@nixpkgs.nixlore.dev>
References: <269493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269493/commits/ab9f0c55e1041802e09a87b06ead9c0995b885df
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TODO: send it to upstream
---
 .../by-name/oh/oh-my-fish/001-writable-omf-path.diff | 12 ++++++++++++
 pkgs/by-name/oh/oh-my-fish/package.nix               |  6 +++++-
 2 files changed, 17 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/oh/oh-my-fish/001-writable-omf-path.diff

diff --git a/pkgs/by-name/oh/oh-my-fish/001-writable-omf-path.diff b/pkgs/by-name/oh/oh-my-fish/001-writable-omf-path.diff
new file mode 100644
index 000000000000..d31fa8ee7ef5
--- /dev/null
+++ b/pkgs/by-name/oh/oh-my-fish/001-writable-omf-path.diff
@@ -0,0 +1,12 @@
+diff -Naur source/bin/install source-new/bin/install
+--- source/bin/install	1969-12-31 21:00:01.000000000 -0300
++++ source-new/bin/install	2023-11-23 12:48:55.695330320 -0300
+@@ -245,6 +245,8 @@
+   command cp -r "$OFFLINE_PATH" "$OMF_PATH"
+     or abort "Failed to copy source!"
+
++  chmod -R u+w "$OMF_PATH"
++
+   # Set up Git remotes only if the offline install is a Git repository.
+   test -d "$OMF_PATH/.git"
+     and set_git_remotes
diff --git a/pkgs/by-name/oh/oh-my-fish/package.nix b/pkgs/by-name/oh/oh-my-fish/package.nix
index 0801eb628347..ff6d0a69b321 100644
--- a/pkgs/by-name/oh/oh-my-fish/package.nix
+++ b/pkgs/by-name/oh/oh-my-fish/package.nix
@@ -17,6 +17,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-msItKEPe7uSUpDAfCfdYZjt5NyfM3KtOrLUTO9NGqlg=";
   };
 
+  patches = [
+    ./001-writable-omf-path.diff
+  ];
+
   buildInputs = [
     fish
   ];
@@ -54,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
       easy to use.
     '';
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ AndersonTorres ];
+    maintainers = with lib.maintainers; [ ];
     mainProgram = "omf-install";
     inherit (fish.meta) platforms;
   };
