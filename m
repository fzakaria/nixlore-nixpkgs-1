From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sabnzbd: 4.2.3 -> 4.3.0
Date: Thu, 02 May 2024 01:31:19 +0000
Message-ID: <308405.patch.9df673937ad5@nixpkgs.nixlore.dev>
In-Reply-To: <308405@nixpkgs.nixlore.dev>
References: <308405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308405/commits/9df673937ad50142905ac62774b808a1e6470005
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sabnzbd/package.nix | 89 +++++++++++++++++++++++++++++
 pkgs/servers/sabnzbd/default.nix    | 88 ----------------------------
 pkgs/top-level/all-packages.nix     |  2 -
 3 files changed, 89 insertions(+), 90 deletions(-)
 create mode 100644 pkgs/by-name/sa/sabnzbd/package.nix
 delete mode 100644 pkgs/servers/sabnzbd/default.nix

diff --git a/pkgs/by-name/sa/sabnzbd/package.nix b/pkgs/by-name/sa/sabnzbd/package.nix
new file mode 100644
index 000000000000..9bcfe9b0ec4f
--- /dev/null
+++ b/pkgs/by-name/sa/sabnzbd/package.nix
@@ -0,0 +1,89 @@
+{ lib, stdenv
+, coreutils
+, fetchFromGitHub
+, python3
+, par2cmdline-turbo
+, unzip
+, unrar
+, p7zip
+, util-linux
+, makeWrapper
+, nixosTests
+}:
+
+let
+  pythonEnv = python3.withPackages(ps: with ps; [
+    apprise
+    babelfish
+    cffi
+    chardet
+    cheetah3
+    cheroot
+    cherrypy
+    configobj
+    cryptography
+    feedparser
+    guessit
+    jaraco-classes
+    jaraco-collections
+    jaraco-context
+    jaraco-functools
+    jaraco-text
+    more-itertools
+    notify2
+    orjson
+    portend
+    puremagic
+    pycparser
+    pysocks
+    python-dateutil
+    pytz
+    rebulk
+    sabctools
+    sabyenc3
+    sgmllib3k
+    six
+    tempora
+    zc-lockfile
+  ]);
+  path = lib.makeBinPath [ coreutils par2cmdline-turbo unrar unzip p7zip util-linux ];
+in stdenv.mkDerivation rec {
+  version = "4.3.0";
+  pname = "sabnzbd";
+
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-2zRhDFKbWq4JA7XE5/VFbfkN2ZQcqcuqGD5kjHmeXUA=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ pythonEnv ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -R * $out/
+    mkdir $out/bin
+    echo "${pythonEnv}/bin/python $out/SABnzbd.py \$*" > $out/bin/sabnzbd
+    chmod +x $out/bin/sabnzbd
+    wrapProgram $out/bin/sabnzbd --set PATH ${path}
+
+    runHook postInstall
+  '';
+
+  passthru.tests = {
+    smoke-test = nixosTests.sabnzbd;
+  };
+
+  meta = with lib; {
+    description = "Usenet NZB downloader, par2 repairer and auto extracting server";
+    homepage = "https://sabnzbd.org";
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+    maintainers = with lib.maintainers; [ jojosch adamcstephens ];
+    mainProgram = "sabnzbd";
+  };
+}
diff --git a/pkgs/servers/sabnzbd/default.nix b/pkgs/servers/sabnzbd/default.nix
deleted file mode 100644
index 4b95a1841e47..000000000000
--- a/pkgs/servers/sabnzbd/default.nix
+++ /dev/null
@@ -1,88 +0,0 @@
-{ lib, stdenv
-, coreutils
-, fetchFromGitHub
-, python3
-, par2cmdline-turbo
-, unzip
-, unrar
-, p7zip
-, util-linux
-, makeWrapper
-, nixosTests
-}:
-
-let
-  pythonEnv = python3.withPackages(ps: with ps; [
-    babelfish
-    cffi
-    chardet
-    cheetah3
-    cheroot
-    cherrypy
-    configobj
-    cryptography
-    feedparser
-    guessit
-    jaraco-classes
-    jaraco-collections
-    jaraco-context
-    jaraco-functools
-    jaraco-text
-    more-itertools
-    notify2
-    orjson
-    portend
-    puremagic
-    pycparser
-    pysocks
-    python-dateutil
-    pytz
-    rebulk
-    sabctools
-    sabyenc3
-    sgmllib3k
-    six
-    tempora
-    zc-lockfile
-  ]);
-  path = lib.makeBinPath [ coreutils par2cmdline-turbo unrar unzip p7zip util-linux ];
-in stdenv.mkDerivation rec {
-  version = "4.2.3";
-  pname = "sabnzbd";
-
-  src = fetchFromGitHub {
-    owner = pname;
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-DM+sgrb7Zvtvp0th8GlOloSBcD8mG1RYyM91+uvCOgU=";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ pythonEnv ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out
-    cp -R * $out/
-    mkdir $out/bin
-    echo "${pythonEnv}/bin/python $out/SABnzbd.py \$*" > $out/bin/sabnzbd
-    chmod +x $out/bin/sabnzbd
-    wrapProgram $out/bin/sabnzbd --set PATH ${path}
-
-    runHook postInstall
-  '';
-
-  passthru.tests = {
-    smoke-test = nixosTests.sabnzbd;
-  };
-
-  meta = with lib; {
-    description = "Usenet NZB downloader, par2 repairer and auto extracting server";
-    homepage = "https://sabnzbd.org";
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-    maintainers = with lib.maintainers; [ jojosch adamcstephens ];
-    mainProgram = "sabnzbd";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c0054b6f0a94..e7fd8e3aa9c3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25632,8 +25632,6 @@ with pkgs;
 
   asterisk-ldap = lowPrio (asterisk.override { ldapSupport = true; });
 
-  sabnzbd = callPackage ../servers/sabnzbd { };
-
   baserow = callPackage ../servers/baserow { };
 
   bftpd = callPackage ../servers/ftp/bftpd { };
