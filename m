From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] firewalld: wrap gui programs with qt6
Date: Thu, 13 Mar 2025 06:08:13 +0000
Message-ID: <389437.patch.ee19ecd464c9@nixpkgs.nixlore.dev>
In-Reply-To: <389437@nixpkgs.nixlore.dev>
References: <389437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389437/commits/ee19ecd464c92be604bc98433b985b5dc233637f
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firewalld/package.nix | 53 ++++++++++++++++-----------
 1 file changed, 32 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/fi/firewalld/package.nix b/pkgs/by-name/fi/firewalld/package.nix
index dae4be7bc773..9c54afb0f871 100644
--- a/pkgs/by-name/fi/firewalld/package.nix
+++ b/pkgs/by-name/fi/firewalld/package.nix
@@ -21,6 +21,7 @@
   networkmanagerapplet,
   pkg-config,
   python3,
+  qt6,
   sysctl,
   wrapGAppsNoGuiHook,
   withGui ? false,
@@ -72,24 +73,28 @@ stdenv.mkDerivation rec {
         --replace-fail "/usr/bin/nm-connection-editor" "${networkmanagerapplet}/bin/nm-connection-editor"
     '';
 
-  nativeBuildInputs = [
-    autoconf
-    automake
-    docbook_xml_dtd_42
-    docbook-xsl-nons
-    glib
-    intltool
-    ipset
-    iptables
-    kmod
-    libxml2
-    libxslt
-    pkg-config
-    python3
-    python3.pkgs.wrapPython
-    sysctl
-    wrapGAppsNoGuiHook
-  ];
+  nativeBuildInputs =
+    [
+      autoconf
+      automake
+      docbook_xml_dtd_42
+      docbook-xsl-nons
+      glib
+      intltool
+      ipset
+      iptables
+      kmod
+      libxml2
+      libxslt
+      pkg-config
+      python3
+      python3.pkgs.wrapPython
+      sysctl
+      wrapGAppsNoGuiHook
+    ]
+    ++ lib.optionals withGui [
+      qt6.wrapQtAppsHook
+    ];
 
   buildInputs =
     [
@@ -105,6 +110,7 @@ stdenv.mkDerivation rec {
     ++ lib.optionals withGui [
       gtk3
       libnotify
+      qt6.qtbase
     ];
 
   preConfigure = ''
@@ -116,10 +122,15 @@ stdenv.mkDerivation rec {
   '';
 
   dontWrapGApps = true;
+  dontWrapQtApps = true;
 
-  preFixup = ''
-    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
-  '';
+  preFixup =
+    ''
+      makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+    ''
+    + lib.optionalString withGui ''
+      makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+    '';
 
   postFixup = ''
     chmod +x $out/share/firewalld/*.py $out/share/firewalld/testsuite/python/*.py $out/share/firewalld/testsuite/{,integration/}testsuite
