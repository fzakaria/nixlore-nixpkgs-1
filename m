From: "loco-choco" <contact@locochoco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] irpf: move derivation to /pkgs/by-name/ir/irpf
Date: Mon, 01 Apr 2024 23:37:49 +0000
Message-ID: <300812.patch.df0ba5c92d68@nixpkgs.nixlore.dev>
In-Reply-To: <300812@nixpkgs.nixlore.dev>
References: <300812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300812/commits/df0ba5c92d6853e48101814f585af52df253850e
X-GitHub-Login: loco-choco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/finance/irpf/default.nix | 88 ----------------------
 pkgs/by-name/ir/irpf/package.nix           | 88 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 88 insertions(+), 90 deletions(-)
 delete mode 100644 pkgs/applications/finance/irpf/default.nix
 create mode 100644 pkgs/by-name/ir/irpf/package.nix

diff --git a/pkgs/applications/finance/irpf/default.nix b/pkgs/applications/finance/irpf/default.nix
deleted file mode 100644
index 4b358c62a13e..000000000000
--- a/pkgs/applications/finance/irpf/default.nix
+++ /dev/null
@@ -1,88 +0,0 @@
-{ lib
-, stdenvNoCC
-, fetchzip
-, copyDesktopItems
-, jdk11
-, makeDesktopItem
-, makeWrapper
-, unzip
-, xdg-utils
-, writeScript
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "irpf";
-  version = "2024-1.1";
-
-  # https://www.gov.br/receitafederal/pt-br/centrais-de-conteudo/download/pgd/dirpf
-  # Para outros sistemas operacionais -> Multi
-  src = let
-    year = lib.head (lib.splitVersion version);
-  in fetchzip {
-    url = "https://downloadirpf.receita.fazenda.gov.br/irpf/${year}/irpf/arquivos/IRPF${version}.zip";
-    hash = "sha256-7Eh5XhZKs2DAQC33ICUG+mgjEU7H3jdYZSeiHNJ6I6Q=";
-  };
-
-  passthru.updateScript = writeScript "update-irpf" ''
-    #!/usr/bin/env nix-shell
-    #!nix-shell -i bash -p curl pup common-updater-scripts
-
-    set -eu -o pipefail
-    #parses the html with the install links for the containers that contain the instalation files of type 'file archive, gets the version number of each version, and sorts to get the latest one on the website
-    version="$(curl -s https://www.gov.br/receitafederal/pt-br/centrais-de-conteudo/download/pgd/dirpf | pup '.rfb_container .rfb_ositem:parent-of(.fa-file-archive) attr{href}' | grep -oP "IRPF\K(\d+)-[\d.]+\d" | sort -r |  head -1)"
-    update-source-version irpf "$version"
-  '';
-
-  nativeBuildInputs = [ unzip makeWrapper copyDesktopItems ];
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = pname;
-      exec = pname;
-      icon = "rfb64";
-      desktopName = "Imposto de Renda Pessoa Física";
-      comment = "Programa Oficial da Receita para elaboração do IRPF";
-      categories = [ "Office" ];
-    })
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    BASEDIR="$out/share/${pname}"
-    mkdir -p "$BASEDIR"
-
-    cp --no-preserve=mode -r help lib lib-modulos "$BASEDIR"
-
-    install -Dm644 irpf.jar Leia-me.htm offline.png online.png pgd-updater.jar "$BASEDIR"
-
-    # make xdg-open overrideable at runtime
-    makeWrapper ${jdk11}/bin/java $out/bin/${pname} \
-      --add-flags "-Dawt.useSystemAAFontSettings=on" \
-      --add-flags "-Dswing.aatext=true" \
-      --add-flags "-jar $BASEDIR/${pname}.jar" \
-      --suffix PATH : ${lib.makeBinPath [ xdg-utils ]} \
-      --set _JAVA_AWT_WM_NONREPARENTING 1 \
-      --set AWT_TOOLKIT MToolkit
-
-    mkdir -p $out/share/pixmaps
-    unzip -j lib/ppgd-icones-4.0.jar icones/rfb64.png -d $out/share/pixmaps
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Brazillian government application for reporting income tax";
-    longDescription = ''
-      Brazillian government application for reporting income tax.
-
-      IRFP - Imposto de Renda Pessoa Física - Receita Federal do Brasil.
-    '';
-    homepage = "https://www.gov.br/receitafederal/pt-br";
-    license = licenses.unfree;
-    platforms = platforms.all;
-    sourceProvenance = with sourceTypes; [ binaryBytecode ];
-    maintainers = with maintainers; [ atila bryanasdev000 ];
-    mainProgram = "irpf";
-  };
-}
diff --git a/pkgs/by-name/ir/irpf/package.nix b/pkgs/by-name/ir/irpf/package.nix
new file mode 100644
index 000000000000..4b358c62a13e
--- /dev/null
+++ b/pkgs/by-name/ir/irpf/package.nix
@@ -0,0 +1,88 @@
+{ lib
+, stdenvNoCC
+, fetchzip
+, copyDesktopItems
+, jdk11
+, makeDesktopItem
+, makeWrapper
+, unzip
+, xdg-utils
+, writeScript
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "irpf";
+  version = "2024-1.1";
+
+  # https://www.gov.br/receitafederal/pt-br/centrais-de-conteudo/download/pgd/dirpf
+  # Para outros sistemas operacionais -> Multi
+  src = let
+    year = lib.head (lib.splitVersion version);
+  in fetchzip {
+    url = "https://downloadirpf.receita.fazenda.gov.br/irpf/${year}/irpf/arquivos/IRPF${version}.zip";
+    hash = "sha256-7Eh5XhZKs2DAQC33ICUG+mgjEU7H3jdYZSeiHNJ6I6Q=";
+  };
+
+  passthru.updateScript = writeScript "update-irpf" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p curl pup common-updater-scripts
+
+    set -eu -o pipefail
+    #parses the html with the install links for the containers that contain the instalation files of type 'file archive, gets the version number of each version, and sorts to get the latest one on the website
+    version="$(curl -s https://www.gov.br/receitafederal/pt-br/centrais-de-conteudo/download/pgd/dirpf | pup '.rfb_container .rfb_ositem:parent-of(.fa-file-archive) attr{href}' | grep -oP "IRPF\K(\d+)-[\d.]+\d" | sort -r |  head -1)"
+    update-source-version irpf "$version"
+  '';
+
+  nativeBuildInputs = [ unzip makeWrapper copyDesktopItems ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = pname;
+      exec = pname;
+      icon = "rfb64";
+      desktopName = "Imposto de Renda Pessoa Física";
+      comment = "Programa Oficial da Receita para elaboração do IRPF";
+      categories = [ "Office" ];
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    BASEDIR="$out/share/${pname}"
+    mkdir -p "$BASEDIR"
+
+    cp --no-preserve=mode -r help lib lib-modulos "$BASEDIR"
+
+    install -Dm644 irpf.jar Leia-me.htm offline.png online.png pgd-updater.jar "$BASEDIR"
+
+    # make xdg-open overrideable at runtime
+    makeWrapper ${jdk11}/bin/java $out/bin/${pname} \
+      --add-flags "-Dawt.useSystemAAFontSettings=on" \
+      --add-flags "-Dswing.aatext=true" \
+      --add-flags "-jar $BASEDIR/${pname}.jar" \
+      --suffix PATH : ${lib.makeBinPath [ xdg-utils ]} \
+      --set _JAVA_AWT_WM_NONREPARENTING 1 \
+      --set AWT_TOOLKIT MToolkit
+
+    mkdir -p $out/share/pixmaps
+    unzip -j lib/ppgd-icones-4.0.jar icones/rfb64.png -d $out/share/pixmaps
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Brazillian government application for reporting income tax";
+    longDescription = ''
+      Brazillian government application for reporting income tax.
+
+      IRFP - Imposto de Renda Pessoa Física - Receita Federal do Brasil.
+    '';
+    homepage = "https://www.gov.br/receitafederal/pt-br";
+    license = licenses.unfree;
+    platforms = platforms.all;
+    sourceProvenance = with sourceTypes; [ binaryBytecode ];
+    maintainers = with maintainers; [ atila bryanasdev000 ];
+    mainProgram = "irpf";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7e871887f3ec..d9a80db0b581 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5547,8 +5547,6 @@ with pkgs;
 
   iotools = callPackage ../tools/misc/iotools { };
 
-  irpf = callPackage ../applications/finance/irpf { };
-
   jellycli = callPackage ../applications/audio/jellycli { };
 
   jellyfin = callPackage ../servers/jellyfin {
