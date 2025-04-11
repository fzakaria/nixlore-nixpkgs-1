From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] drawterm: migrate to by-name
Date: Fri, 11 Apr 2025 19:40:47 +0000
Message-ID: <397996.patch.399c9e5999f5@nixpkgs.nixlore.dev>
In-Reply-To: <397996@nixpkgs.nixlore.dev>
References: <397996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397996/commits/399c9e5999f5d7a168c741a8ef6f1ffdb12e2405
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drawterm/package.nix  | 102 ++++++++++++++++++++++++++
 pkgs/tools/admin/drawterm/default.nix | 102 --------------------------
 pkgs/top-level/all-packages.nix       |   6 +-
 3 files changed, 105 insertions(+), 105 deletions(-)
 create mode 100644 pkgs/by-name/dr/drawterm/package.nix
 delete mode 100644 pkgs/tools/admin/drawterm/default.nix

diff --git a/pkgs/by-name/dr/drawterm/package.nix b/pkgs/by-name/dr/drawterm/package.nix
new file mode 100644
index 000000000000..98cf0ea56751
--- /dev/null
+++ b/pkgs/by-name/dr/drawterm/package.nix
@@ -0,0 +1,102 @@
+{
+  stdenv,
+  lib,
+  fetchFrom9Front,
+  unstableGitUpdater,
+  installShellFiles,
+  makeWrapper,
+  apple-sdk_13,
+  xorg,
+  pkg-config,
+  wayland-scanner,
+  pipewire,
+  wayland,
+  wayland-protocols,
+  libxkbcommon,
+  wlr-protocols,
+  pulseaudio,
+  config,
+  nixosTests,
+}:
+
+stdenv.mkDerivation {
+  pname = "drawterm";
+  version = "0-unstable-2025-03-18";
+
+  src = fetchFrom9Front {
+    owner = "plan9front";
+    repo = "drawterm";
+    rev = "0b43ac046ca81d78e9eca535ab1e92971d30405a";
+    hash = "sha256-L0a81zwzIKwnRK/Mu/kW1oHoJCroa+VDNGj7CI90WMQ=";
+  };
+
+  enableParallelBuilding = true;
+  strictDeps = true;
+  nativeBuildInputs =
+    [ installShellFiles ]
+    ++ {
+      linux = [
+        pkg-config
+        wayland-scanner
+      ];
+      unix = [ makeWrapper ];
+      osx-cocoa = [ ];
+    }
+    ."${config}" or (throw "unsupported CONF");
+
+  buildInputs =
+    {
+      linux = [
+        pipewire
+        wayland
+        wayland-protocols
+        libxkbcommon
+        wlr-protocols
+      ];
+      unix = [
+        xorg.libX11
+        xorg.libXt
+      ];
+      osx-cocoa = [ apple-sdk_13 ];
+    }
+    ."${config}" or (throw "unsupported CONF");
+
+  makeFlags = [ "CONF=${config}" ] ++ lib.optional (config == "osx-cocoa") "CC=clang";
+
+  installPhase =
+    {
+      linux = ''
+        install -Dm755 -t $out/bin/ drawterm
+      '';
+      unix = ''
+        # wrapping the oss output with pulse seems to be the easiest
+        mv drawterm drawterm.bin
+        install -Dm755 -t $out/bin/ drawterm.bin
+        makeWrapper ${pulseaudio}/bin/padsp $out/bin/drawterm --add-flags $out/bin/drawterm.bin
+      '';
+      osx-cocoa = ''
+        mkdir -p $out/{Applications,bin}
+        mv gui-cocoa/drawterm.app $out/Applications/
+        mv drawterm $out/Applications/drawterm.app/
+        ln -s $out/Applications/drawterm.app/drawterm $out/bin/
+      '';
+    }
+    ."${config}" or (throw "unsupported CONF")
+    + ''
+      installManPage drawterm.1
+    '';
+
+  passthru = {
+    updateScript = unstableGitUpdater { shallowClone = false; };
+    tests = nixosTests.drawterm;
+  };
+
+  meta = with lib; {
+    description = "Connect to Plan 9 CPU servers from other operating systems";
+    homepage = "https://drawterm.9front.org/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ moody ];
+    platforms = platforms.linux ++ platforms.darwin;
+    mainProgram = "drawterm";
+  };
+}
diff --git a/pkgs/tools/admin/drawterm/default.nix b/pkgs/tools/admin/drawterm/default.nix
deleted file mode 100644
index 98cf0ea56751..000000000000
--- a/pkgs/tools/admin/drawterm/default.nix
+++ /dev/null
@@ -1,102 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFrom9Front,
-  unstableGitUpdater,
-  installShellFiles,
-  makeWrapper,
-  apple-sdk_13,
-  xorg,
-  pkg-config,
-  wayland-scanner,
-  pipewire,
-  wayland,
-  wayland-protocols,
-  libxkbcommon,
-  wlr-protocols,
-  pulseaudio,
-  config,
-  nixosTests,
-}:
-
-stdenv.mkDerivation {
-  pname = "drawterm";
-  version = "0-unstable-2025-03-18";
-
-  src = fetchFrom9Front {
-    owner = "plan9front";
-    repo = "drawterm";
-    rev = "0b43ac046ca81d78e9eca535ab1e92971d30405a";
-    hash = "sha256-L0a81zwzIKwnRK/Mu/kW1oHoJCroa+VDNGj7CI90WMQ=";
-  };
-
-  enableParallelBuilding = true;
-  strictDeps = true;
-  nativeBuildInputs =
-    [ installShellFiles ]
-    ++ {
-      linux = [
-        pkg-config
-        wayland-scanner
-      ];
-      unix = [ makeWrapper ];
-      osx-cocoa = [ ];
-    }
-    ."${config}" or (throw "unsupported CONF");
-
-  buildInputs =
-    {
-      linux = [
-        pipewire
-        wayland
-        wayland-protocols
-        libxkbcommon
-        wlr-protocols
-      ];
-      unix = [
-        xorg.libX11
-        xorg.libXt
-      ];
-      osx-cocoa = [ apple-sdk_13 ];
-    }
-    ."${config}" or (throw "unsupported CONF");
-
-  makeFlags = [ "CONF=${config}" ] ++ lib.optional (config == "osx-cocoa") "CC=clang";
-
-  installPhase =
-    {
-      linux = ''
-        install -Dm755 -t $out/bin/ drawterm
-      '';
-      unix = ''
-        # wrapping the oss output with pulse seems to be the easiest
-        mv drawterm drawterm.bin
-        install -Dm755 -t $out/bin/ drawterm.bin
-        makeWrapper ${pulseaudio}/bin/padsp $out/bin/drawterm --add-flags $out/bin/drawterm.bin
-      '';
-      osx-cocoa = ''
-        mkdir -p $out/{Applications,bin}
-        mv gui-cocoa/drawterm.app $out/Applications/
-        mv drawterm $out/Applications/drawterm.app/
-        ln -s $out/Applications/drawterm.app/drawterm $out/bin/
-      '';
-    }
-    ."${config}" or (throw "unsupported CONF")
-    + ''
-      installManPage drawterm.1
-    '';
-
-  passthru = {
-    updateScript = unstableGitUpdater { shallowClone = false; };
-    tests = nixosTests.drawterm;
-  };
-
-  meta = with lib; {
-    description = "Connect to Plan 9 CPU servers from other operating systems";
-    homepage = "https://drawterm.9front.org/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ moody ];
-    platforms = platforms.linux ++ platforms.darwin;
-    mainProgram = "drawterm";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1f1415a39d75..515377109edf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14129,9 +14129,9 @@ with pkgs;
     buildServerGui = false;
   };
 
-  drawterm = callPackage ../tools/admin/drawterm { config = "unix"; };
-  drawterm-wayland = callPackage ../tools/admin/drawterm { config = "linux"; };
-  drawterm-cocoa = callPackage ../tools/admin/drawterm { config = "osx-cocoa"; };
+  drawterm = callPackage ../by-name/dr/drawterm/package.nix { config = "unix"; };
+  drawterm-wayland = callPackage ../by-name/dr/drawterm/package.nix { config = "linux"; };
+  drawterm-cocoa = callPackage ../by-name/dr/drawterm/package.nix { config = "osx-cocoa"; };
 
   droopy = python3Packages.callPackage ../applications/networking/droopy { };
 
