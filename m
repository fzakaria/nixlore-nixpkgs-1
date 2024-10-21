From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pan: move to pkgs/by-name
Date: Mon, 21 Oct 2024 13:46:32 +0000
Message-ID: <350245.patch.92137f897a53@nixpkgs.nixlore.dev>
In-Reply-To: <350245@nixpkgs.nixlore.dev>
References: <350245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350245/commits/92137f897a535b2e7e321fbdeff3a3b2b40b827d
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/newsreaders/pan/default.nix    | 63 -------------------
 pkgs/by-name/pa/pan/package.nix               | 63 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 63 insertions(+), 65 deletions(-)
 delete mode 100644 pkgs/applications/networking/newsreaders/pan/default.nix
 create mode 100644 pkgs/by-name/pa/pan/package.nix

diff --git a/pkgs/applications/networking/newsreaders/pan/default.nix b/pkgs/applications/networking/newsreaders/pan/default.nix
deleted file mode 100644
index 4e23246a6d42..000000000000
--- a/pkgs/applications/networking/newsreaders/pan/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{ spellChecking ? true
-, lib
-, stdenv
-, fetchFromGitLab
-, autoreconfHook
-, pkg-config
-, gtk3
-, gtkspell3
-, gmime3
-, gettext
-, intltool
-, itstool
-, libxml2
-, libnotify
-, gnutls
-, makeWrapper
-, gnupg
-, gnomeSupport ? true
-, libsecret
-, gcr
-}:
-
-stdenv.mkDerivation rec {
-  pname = "pan";
-  version = "0.158";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.gnome.org";
-    owner = "GNOME";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-gcs3TsUzZAW8PhNPMzyOfwu+2SNynjRgfxdGIfAHrpA=";
-  };
-
-  nativeBuildInputs = [ autoreconfHook pkg-config gettext intltool itstool libxml2 makeWrapper ];
-
-  buildInputs = [ gtk3 gmime3 libnotify gnutls ]
-    ++ lib.optional spellChecking gtkspell3
-    ++ lib.optionals gnomeSupport [ libsecret gcr ];
-
-  configureFlags = [
-    "--with-dbus"
-    "--with-gtk3"
-    "--with-gnutls"
-    "--enable-libnotify"
-  ] ++ lib.optional spellChecking "--with-gtkspell"
-  ++ lib.optional gnomeSupport "--enable-gkr";
-
-  postInstall = ''
-    wrapProgram $out/bin/pan --suffix PATH : ${gnupg}/bin
-  '';
-
-  enableParallelBuilding = true;
-
-  meta = with lib; {
-    description = "GTK-based Usenet newsreader good at both text and binaries";
-    mainProgram = "pan";
-    homepage = "http://pan.rebelbase.com/";
-    maintainers = with maintainers; [ aleksana ];
-    platforms = platforms.linux;
-    license = with licenses; [ gpl2Only fdl11Only ];
-  };
-}
diff --git a/pkgs/by-name/pa/pan/package.nix b/pkgs/by-name/pa/pan/package.nix
new file mode 100644
index 000000000000..4e23246a6d42
--- /dev/null
+++ b/pkgs/by-name/pa/pan/package.nix
@@ -0,0 +1,63 @@
+{ spellChecking ? true
+, lib
+, stdenv
+, fetchFromGitLab
+, autoreconfHook
+, pkg-config
+, gtk3
+, gtkspell3
+, gmime3
+, gettext
+, intltool
+, itstool
+, libxml2
+, libnotify
+, gnutls
+, makeWrapper
+, gnupg
+, gnomeSupport ? true
+, libsecret
+, gcr
+}:
+
+stdenv.mkDerivation rec {
+  pname = "pan";
+  version = "0.158";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "GNOME";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-gcs3TsUzZAW8PhNPMzyOfwu+2SNynjRgfxdGIfAHrpA=";
+  };
+
+  nativeBuildInputs = [ autoreconfHook pkg-config gettext intltool itstool libxml2 makeWrapper ];
+
+  buildInputs = [ gtk3 gmime3 libnotify gnutls ]
+    ++ lib.optional spellChecking gtkspell3
+    ++ lib.optionals gnomeSupport [ libsecret gcr ];
+
+  configureFlags = [
+    "--with-dbus"
+    "--with-gtk3"
+    "--with-gnutls"
+    "--enable-libnotify"
+  ] ++ lib.optional spellChecking "--with-gtkspell"
+  ++ lib.optional gnomeSupport "--enable-gkr";
+
+  postInstall = ''
+    wrapProgram $out/bin/pan --suffix PATH : ${gnupg}/bin
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "GTK-based Usenet newsreader good at both text and binaries";
+    mainProgram = "pan";
+    homepage = "http://pan.rebelbase.com/";
+    maintainers = with maintainers; [ aleksana ];
+    platforms = platforms.linux;
+    license = with licenses; [ gpl2Only fdl11Only ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 85dc76a96bfc..3165b6cd8f90 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31669,8 +31669,6 @@ with pkgs;
 
   ncpamixer = callPackage ../applications/audio/ncpamixer { };
 
-  pan = callPackage ../applications/networking/newsreaders/pan { };
-
   panotools = callPackage ../applications/graphics/panotools { };
 
   paprefs = callPackage ../applications/audio/paprefs { };
