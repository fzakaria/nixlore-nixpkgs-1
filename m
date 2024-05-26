From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vms-empire: migrate to by-name
Date: Sun, 26 May 2024 01:18:56 +0000
Message-ID: <314723.patch.5d9de240e36e@nixpkgs.nixlore.dev>
In-Reply-To: <314723@nixpkgs.nixlore.dev>
References: <314723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314723/commits/5d9de240e36e961d38bd703cc3140be38aac3dc6
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vm/vms-empire/package.nix | 62 ++++++++++++++++++++++++++
 pkgs/games/vms-empire/default.nix      | 62 --------------------------
 pkgs/top-level/all-packages.nix        |  2 -
 3 files changed, 62 insertions(+), 64 deletions(-)
 create mode 100644 pkgs/by-name/vm/vms-empire/package.nix
 delete mode 100644 pkgs/games/vms-empire/default.nix

diff --git a/pkgs/by-name/vm/vms-empire/package.nix b/pkgs/by-name/vm/vms-empire/package.nix
new file mode 100644
index 000000000000..9da37789f7cd
--- /dev/null
+++ b/pkgs/by-name/vm/vms-empire/package.nix
@@ -0,0 +1,62 @@
+{ lib
+, stdenv
+, fetchurl
+, ncurses
+, xmlto
+, docbook_xml_dtd_44
+, docbook_xsl
+, installShellFiles
+}:
+
+stdenv.mkDerivation rec {
+  pname = "vms-empire";
+  version = "1.16";
+
+  src = fetchurl{
+    url = "http://www.catb.org/~esr/${pname}/${pname}-${version}.tar.gz";
+    hash = "sha256-XETIbt/qVU+TpamPc2WQynqqUuZqkTUnItBprjg+gPk=";
+  };
+
+  nativeBuildInputs = [ installShellFiles ];
+  buildInputs = [
+    ncurses
+    xmlto
+    docbook_xml_dtd_44
+    docbook_xsl
+  ];
+
+  postBuild = ''
+    xmlto man vms-empire.xml
+    xmlto html-nochunks vms-empire.xml
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -D vms-empire -t ${placeholder "out"}/bin/
+    install -D vms-empire.html -t ${placeholder "out"}/share/doc/${pname}/
+    install -D vms-empire.desktop -t ${placeholder "out"}/share/applications/
+    install -D vms-empire.png -t ${placeholder "out"}/share/icons/hicolor/48x48/apps/
+    install -D vms-empire.xml -t ${placeholder "out"}/share/appdata/
+    installManPage empire.6
+    runHook postInstall
+  '';
+
+  hardeningDisable = [ "format" ];
+
+  meta = with lib; {
+    homepage = "http://catb.org/~esr/vms-empire/";
+    description = "The ancestor of all expand/explore/exploit/exterminate games";
+    mainProgram = "vms-empire";
+    longDescription = ''
+      Empire is a simulation of a full-scale war between two emperors, the
+      computer and you. Naturally, there is only room for one, so the object of
+      the game is to destroy the other. The computer plays by the same rules
+      that you do. This game was ancestral to all later
+      expand/explore/exploit/exterminate games, including Civilization and
+      Master of Orion.
+    '';
+    license = licenses.gpl2Only;
+    maintainers = [ maintainers.AndersonTorres ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/games/vms-empire/default.nix b/pkgs/games/vms-empire/default.nix
deleted file mode 100644
index 9da37789f7cd..000000000000
--- a/pkgs/games/vms-empire/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, ncurses
-, xmlto
-, docbook_xml_dtd_44
-, docbook_xsl
-, installShellFiles
-}:
-
-stdenv.mkDerivation rec {
-  pname = "vms-empire";
-  version = "1.16";
-
-  src = fetchurl{
-    url = "http://www.catb.org/~esr/${pname}/${pname}-${version}.tar.gz";
-    hash = "sha256-XETIbt/qVU+TpamPc2WQynqqUuZqkTUnItBprjg+gPk=";
-  };
-
-  nativeBuildInputs = [ installShellFiles ];
-  buildInputs = [
-    ncurses
-    xmlto
-    docbook_xml_dtd_44
-    docbook_xsl
-  ];
-
-  postBuild = ''
-    xmlto man vms-empire.xml
-    xmlto html-nochunks vms-empire.xml
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    install -D vms-empire -t ${placeholder "out"}/bin/
-    install -D vms-empire.html -t ${placeholder "out"}/share/doc/${pname}/
-    install -D vms-empire.desktop -t ${placeholder "out"}/share/applications/
-    install -D vms-empire.png -t ${placeholder "out"}/share/icons/hicolor/48x48/apps/
-    install -D vms-empire.xml -t ${placeholder "out"}/share/appdata/
-    installManPage empire.6
-    runHook postInstall
-  '';
-
-  hardeningDisable = [ "format" ];
-
-  meta = with lib; {
-    homepage = "http://catb.org/~esr/vms-empire/";
-    description = "The ancestor of all expand/explore/exploit/exterminate games";
-    mainProgram = "vms-empire";
-    longDescription = ''
-      Empire is a simulation of a full-scale war between two emperors, the
-      computer and you. Naturally, there is only room for one, so the object of
-      the game is to destroy the other. The computer plays by the same rules
-      that you do. This game was ancestral to all later
-      expand/explore/exploit/exterminate games, including Civilization and
-      Master of Orion.
-    '';
-    license = licenses.gpl2Only;
-    maintainers = [ maintainers.AndersonTorres ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index acc4b8c93379..768d14d61949 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37452,8 +37452,6 @@ with pkgs;
 
   vitetris = callPackage ../games/vitetris { };
 
-  vms-empire = callPackage ../games/vms-empire { };
-
   voxelands = callPackage ../games/voxelands { };
 
   vvvvvv = callPackage ../by-name/vv/vvvvvv/package.nix {
