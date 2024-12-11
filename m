From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catamaran: expose package
Date: Wed, 11 Dec 2024 16:29:08 +0000
Message-ID: <364268.patch.5c3ff4bfb647@nixpkgs.nixlore.dev>
In-Reply-To: <364268@nixpkgs.nixlore.dev>
References: <364268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364268/commits/5c3ff4bfb647dac1cf3d884b8e75db56f5fc4fb3
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catamaran/package.nix | 42 +++++++++++++++++++++++++++
 pkgs/data/fonts/catamaran/default.nix | 42 ---------------------------
 2 files changed, 42 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/by-name/ca/catamaran/package.nix
 delete mode 100644 pkgs/data/fonts/catamaran/default.nix

diff --git a/pkgs/by-name/ca/catamaran/package.nix b/pkgs/by-name/ca/catamaran/package.nix
new file mode 100644
index 000000000000..4bb45e008815
--- /dev/null
+++ b/pkgs/by-name/ca/catamaran/package.nix
@@ -0,0 +1,42 @@
+{
+  stdenvNoCC,
+  lib,
+  fetchzip,
+}:
+stdenvNoCC.mkDerivation rec {
+  pname = "catamaran";
+  version = "0-unstable-2024-03-02";
+
+  src = fetchzip {
+    url = "https://www.1001fonts.com/download/catamaran.zip";
+    stripRoot = false;
+    hash = "sha256-9s11lZSS4pYJZwl8Uk7qtdwfZ2bkoZkSIf1MkQlv7H4=";
+  };
+
+  stripRoot = false;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/fonts/truetype
+    mv *.ttf $out/share/fonts/truetype/
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://fonts.google.com/specimen/Catamaran";
+    description = "A stylish sans-serif Tamil and Latin typeface";
+    longDescription = ''
+      Catamaran is a Unicode-compliant Latin and Tamil text type family designed for the digital age.
+      The Tamil is monolinear and was designed alongside the sans serif Latin and Devanagari family Palanquin.
+
+      It currently comprises of 9 text weights, making it a versatile family that strikes a balance between typographic conventions and that bit of sparkle.
+      (A catamaran is a multihulled vessel consisting of two parallel hulls of equal size.
+      The catamaran concept is a relative newcomer for Western boat designers, been used since time immemorial among the Dravidian people, in South India.)
+    '';
+    license = licenses.ofl;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/data/fonts/catamaran/default.nix b/pkgs/data/fonts/catamaran/default.nix
deleted file mode 100644
index 1b66f827db9b..000000000000
--- a/pkgs/data/fonts/catamaran/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  stdenvNoCC,
-  lib,
-  fetchzip,
-}:
-stdenvNoCC.mkDerivation rec {
-  pname = "catamaran";
-  version = "0-unstable-2024-03-02";
-
-  src = fetchzip {
-    url = "https://www.1001fonts.com/download/catamaran.zip";
-    stripRoot = false;
-    hash = "sha256-9s11lZSS4pYJZwl8Uk7qtdwfZ2bkoZkSIf1MkQlv7H4=";
-  };
-
-  stripRoot = false;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/fonts/truetype
-    mv *.ttf $out/share/fonts/truetype/
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    homepage = "https://fonts.google.com/specimen/Catamaran";
-    description = "A stylish sans-serif Tamil and Latin typeface";
-    longDescription = ''
-      Catamaran is a Unicode-compliant Latin and Tamil text type family designed for the digital age.
-      The Tamil is monolinear and was designed alongside the sans serif Latin and Devanagari family Palanquin.
-
-      It currently comprises of 9 text weights, making it a versatile family that strikes a balance between typographic conventions and that bit of sparkle.
-      (A catamaran is a multihulled vessel consisting of two parallel hulls of equal size.
-      The catamaran concept is a relative newcomer for Western boat designers, been used since time immemorial among the Dravidian people, in South India.)
-    '';
-    license = licenses.ofl;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ wyred50 ];
-  };
-}
