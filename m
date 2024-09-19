From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] signond: add plugin wrapper
Date: Thu, 19 Sep 2024 13:10:17 +0000
Message-ID: <343023.patch.8c5f85d75c88@nixpkgs.nixlore.dev>
In-Reply-To: <343023@nixpkgs.nixlore.dev>
References: <343023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343023/commits/8c5f85d75c88d676c04ce4dcc652fb83741b93cd
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/signond/default.nix | 64 +++++++++++--------
 .../development/libraries/signond/wrapper.nix | 27 ++++++++
 .../gear/signon-kwallet-extension/default.nix |  2 -
 3 files changed, 65 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/development/libraries/signond/wrapper.nix

diff --git a/pkgs/development/libraries/signond/default.nix b/pkgs/development/libraries/signond/default.nix
index 4c442247cd0d..c5927c81e6f4 100644
--- a/pkgs/development/libraries/signond/default.nix
+++ b/pkgs/development/libraries/signond/default.nix
@@ -6,38 +6,50 @@
   qtbase,
   wrapQtAppsHook,
   doxygen,
+  makeWrapper,
+  symlinkJoin,
+  plugins ? [ ],
 }:
 
-stdenv.mkDerivation {
-  pname = "signond";
-  version = "8.61-unstable-2023-11-24";
+let
+  unwrapped = stdenv.mkDerivation {
+    pname = "signond";
+    version = "8.61-unstable-2023-11-24";
 
-  # pinned to fork with Qt6 support
-  src = fetchFromGitLab {
-    owner = "nicolasfella";
-    repo = "signond";
-    rev = "c8ad98249af541514ff7a81634d3295e712f1a39";
-    hash = "sha256-0FcSVF6cPuFEU9h7JIbanoosW/B4rQhFPOq7iBaOdKw=";
-  };
+    # pinned to fork with Qt6 support
+    src = fetchFromGitLab {
+      owner = "nicolasfella";
+      repo = "signond";
+      rev = "c8ad98249af541514ff7a81634d3295e712f1a39";
+      hash = "sha256-0FcSVF6cPuFEU9h7JIbanoosW/B4rQhFPOq7iBaOdKw=";
+    };
 
-  nativeBuildInputs = [
-    qmake
-    doxygen
-    wrapQtAppsHook
-  ];
+    nativeBuildInputs = [
+      qmake
+      doxygen
+      wrapQtAppsHook
+    ];
 
-  buildInputs = [ qtbase ];
+    buildInputs = [ qtbase ];
 
-  preConfigure = ''
-    substituteInPlace src/signond/signond.pro \
-      --replace "/etc" "@out@/etc"
-  '';
+    preConfigure = ''
+      substituteInPlace src/signond/signond.pro \
+        --replace "/etc" "@out@/etc"
+    '';
 
-  meta = with lib; {
-    homepage = "https://gitlab.com/accounts-sso/signond";
-    description = "Signon Daemon for Qt";
-    maintainers = with maintainers; [ freezeboy ];
-    platforms = platforms.linux;
+    meta = with lib; {
+      homepage = "https://gitlab.com/accounts-sso/signond";
+      description = "Signon Daemon for Qt";
+      maintainers = with maintainers; [ freezeboy ];
+      platforms = platforms.linux;
+    };
   };
-}
+in
+if plugins == [ ] then
+  unwrapped
+else
+  import ./wrapper.nix {
+    inherit makeWrapper symlinkJoin plugins;
+    signond = unwrapped;
+  }
 
diff --git a/pkgs/development/libraries/signond/wrapper.nix b/pkgs/development/libraries/signond/wrapper.nix
new file mode 100644
index 000000000000..fd53783ac9ff
--- /dev/null
+++ b/pkgs/development/libraries/signond/wrapper.nix
@@ -0,0 +1,27 @@
+{
+  makeWrapper,
+  symlinkJoin,
+  signond,
+  plugins,
+}:
+
+symlinkJoin {
+  name = "signond-with-plugins-${signond.version}";
+
+  paths = [ signond ] ++ plugins;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postBuild = ''
+    wrapProgram $out/bin/signond \
+      --set SSO_PLUGINS_DIR "$out/lib/signond/" \
+      --set SSO_EXTENSIONS_DIR "$out/lib/signond/extensions/"
+
+    rm $out/share/dbus-1/services/com.google.code.AccountsSSO.SingleSignOn.service
+
+    substitute ${signond}/share/dbus-1/services/com.google.code.AccountsSSO.SingleSignOn.service $out/share/dbus-1/services/com.google.code.AccountsSSO.SingleSignOn.service \
+      --replace-fail ${signond} $out
+  '';
+
+  inherit (signond) meta;
+}
diff --git a/pkgs/kde/gear/signon-kwallet-extension/default.nix b/pkgs/kde/gear/signon-kwallet-extension/default.nix
index 15900552d50f..7bc71d673466 100644
--- a/pkgs/kde/gear/signon-kwallet-extension/default.nix
+++ b/pkgs/kde/gear/signon-kwallet-extension/default.nix
@@ -10,7 +10,5 @@ mkKdeDerivation {
   extraBuildInputs = [signond];
 
   # NB: not actually broken, just makes it install to $out instead of $signon/lib/extensions
-  # This is useless without a wrapped signond.
-  # FIXME: wrap signond with SSO_EXTENSIONS_DIR=$wrapper/lib/extensions
   extraCmakeFlags = ["-DINSTALL_BROKEN_SIGNON_EXTENSION=1"];
 }
