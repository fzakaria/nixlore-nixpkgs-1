From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nicotine-plus: move to pkgs/by-name
Date: Sat, 09 Mar 2024 23:32:12 +0000
Message-ID: <294593.patch.9e119fe382c0@nixpkgs.nixlore.dev>
In-Reply-To: <294593@nixpkgs.nixlore.dev>
References: <294593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294593/commits/9e119fe382c098b89d57b687baff77bb0c006bb3
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../soulseek/nicotine-plus/default.nix        | 54 -------------------
 pkgs/by-name/ni/nicotine-plus/package.nix     | 54 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 54 insertions(+), 56 deletions(-)
 delete mode 100644 pkgs/applications/networking/soulseek/nicotine-plus/default.nix
 create mode 100644 pkgs/by-name/ni/nicotine-plus/package.nix

diff --git a/pkgs/applications/networking/soulseek/nicotine-plus/default.nix b/pkgs/applications/networking/soulseek/nicotine-plus/default.nix
deleted file mode 100644
index dad01456ba73..000000000000
--- a/pkgs/applications/networking/soulseek/nicotine-plus/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{ lib
-, fetchFromGitHub
-, wrapGAppsHook4
-, gdk-pixbuf
-, gettext
-, gobject-introspection
-, gtk4
-, python3Packages
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "nicotine-plus";
-  version = "3.3.2";
-
-  src = fetchFromGitHub {
-    owner = "nicotine-plus";
-    repo = "nicotine-plus";
-    rev = "refs/tags/${version}";
-    hash = "sha256-dl4fTa+CXsycC+hhSkIzQQxrSkBDPsdrmKdrHPakGig=";
-  };
-
-  nativeBuildInputs = [ gettext wrapGAppsHook4 gobject-introspection ];
-
-  propagatedBuildInputs = [
-    gdk-pixbuf
-    gobject-introspection
-    gtk4
-    python3Packages.pygobject3
-  ];
-
-  postInstall = ''
-    ln -s $out/bin/nicotine $out/bin/nicotine-plus
-  '';
-
-  preFixup = ''
-    gappsWrapperArgs+=(
-      --prefix XDG_DATA_DIRS : "${gtk4}/share/gsettings-schemas/${gtk4.name}"
-    )
-  '';
-
-  doCheck = false;
-
-  meta = with lib; {
-    description = "A graphical client for the SoulSeek peer-to-peer system";
-    longDescription = ''
-      Nicotine+ aims to be a pleasant, free and open source (FOSS) alternative
-      to the official Soulseek client, providing additional functionality while
-      keeping current with the Soulseek protocol.
-    '';
-    homepage = "https://www.nicotine-plus.org";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ klntsky ];
-  };
-}
diff --git a/pkgs/by-name/ni/nicotine-plus/package.nix b/pkgs/by-name/ni/nicotine-plus/package.nix
new file mode 100644
index 000000000000..dad01456ba73
--- /dev/null
+++ b/pkgs/by-name/ni/nicotine-plus/package.nix
@@ -0,0 +1,54 @@
+{ lib
+, fetchFromGitHub
+, wrapGAppsHook4
+, gdk-pixbuf
+, gettext
+, gobject-introspection
+, gtk4
+, python3Packages
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "nicotine-plus";
+  version = "3.3.2";
+
+  src = fetchFromGitHub {
+    owner = "nicotine-plus";
+    repo = "nicotine-plus";
+    rev = "refs/tags/${version}";
+    hash = "sha256-dl4fTa+CXsycC+hhSkIzQQxrSkBDPsdrmKdrHPakGig=";
+  };
+
+  nativeBuildInputs = [ gettext wrapGAppsHook4 gobject-introspection ];
+
+  propagatedBuildInputs = [
+    gdk-pixbuf
+    gobject-introspection
+    gtk4
+    python3Packages.pygobject3
+  ];
+
+  postInstall = ''
+    ln -s $out/bin/nicotine $out/bin/nicotine-plus
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix XDG_DATA_DIRS : "${gtk4}/share/gsettings-schemas/${gtk4.name}"
+    )
+  '';
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "A graphical client for the SoulSeek peer-to-peer system";
+    longDescription = ''
+      Nicotine+ aims to be a pleasant, free and open source (FOSS) alternative
+      to the official Soulseek client, providing additional functionality while
+      keeping current with the Soulseek protocol.
+    '';
+    homepage = "https://www.nicotine-plus.org";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ klntsky ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7951a6b94de3..0814814d5180 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33638,8 +33638,6 @@ with pkgs;
     webkitgtk = webkitgtk_6_0;
   };
 
-  nicotine-plus = callPackage ../applications/networking/soulseek/nicotine-plus { };
-
   nice-dcv-client = callPackage ../applications/networking/remote/nice-dcv-client { };
 
   nixos-shell = callPackage ../tools/virtualization/nixos-shell { };
