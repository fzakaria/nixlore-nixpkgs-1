From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] bluez: nixfmt-rfc-style
Date: Tue, 24 Sep 2024 01:08:01 +0000
Message-ID: <344094.patch.d16cc54433bb@nixpkgs.nixlore.dev>
In-Reply-To: <344094@nixpkgs.nixlore.dev>
References: <344094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344094/commits/d16cc54433bb4ef54340d764dfa7028f0cd668c5
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Again, because list concatenation mess the formatter...
---
 pkgs/by-name/bl/bluez/package.nix | 45 +++++++++++++++++--------------
 1 file changed, 25 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/bl/bluez/package.nix b/pkgs/by-name/bl/bluez/package.nix
index e27c9b3c8fe2..16493e35c8ed 100644
--- a/pkgs/by-name/bl/bluez/package.nix
+++ b/pkgs/by-name/bl/bluez/package.nix
@@ -56,27 +56,32 @@ stdenv.mkDerivation (finalAttrs: {
       })
     ];
 
-  buildInputs = [
-    alsa-lib
-    dbus
-    ell
-    glib
-    json_c
-    libical
-    readline
-    udev
-  ] ++ lib.optionals withPython [
-    python3Packages.python
-  ];
+  buildInputs =
+    [
+      alsa-lib
+      dbus
+      ell
+      glib
+      json_c
+      libical
+      readline
+      udev
+    ]
+    ++ lib.optionals withPython [
+      python3Packages.python
+    ];
 
-  nativeBuildInputs = [
-    docutils
-    pkg-config
-  ] ++ lib.optionals installTests [
-    python3Packages.wrapPython
-  ] ++ lib.optionals withPython [
-    python3Packages.pygments
-  ];
+  nativeBuildInputs =
+    [
+      docutils
+      pkg-config
+    ]
+    ++ lib.optionals installTests [
+      python3Packages.wrapPython
+    ]
+    ++ lib.optionals withPython [
+      python3Packages.pygments
+    ];
 
   outputs =
     [
