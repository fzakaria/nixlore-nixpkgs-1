From: =?utf-8?q?Alc=C3=A9_Lafranque?= <alce@lafranque.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] switch to packages by-name
Date: Sun, 26 May 2024 02:49:33 +0000
Message-ID: <314740.patch.bd7f07de25db@nixpkgs.nixlore.dev>
In-Reply-To: <314740@nixpkgs.nixlore.dev>
References: <314740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314740/commits/bd7f07de25db07769ec6f3e4cab32d748aabde28
X-GitHub-Login: alcelafranque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 48 +++++++++++++++++++
 .../package.nix                               | 48 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 49 insertions(+), 49 deletions(-)
 create mode 100644 pkgs/by-name/pr/proxmox-auto-install-assistant/package.nix
 delete mode 100644 pkgs/tools/misc/proxmox-auto-install-assistant/package.nix

diff --git a/pkgs/by-name/pr/proxmox-auto-install-assistant/package.nix b/pkgs/by-name/pr/proxmox-auto-install-assistant/package.nix
new file mode 100644
index 000000000000..1726cf9fb35b
--- /dev/null
+++ b/pkgs/by-name/pr/proxmox-auto-install-assistant/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  dpkg,
+  autoPatchelfHook,
+  libgcc,
+  xorriso,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "proxmox-auto-install-assistant";
+  version = "8.2.6";
+
+  src = fetchurl {
+    url = "http://download.proxmox.com/debian/pve/dists/bookworm/pve-no-subscription/binary-amd64/proxmox-auto-install-assistant_${version}_amd64.deb";
+    sha256 = "0z222x2pvfs0wz3gcqp5gw8gvrp9jmvkgrydn6rja6xy4rh2a9w4";
+  };
+
+  nativeBuildInputs = [ autoPatchelfHook makeWrapper ];
+  buildInputs = [
+    dpkg
+    libgcc
+    xorriso
+  ];
+
+  unpackPhase = ''
+    dpkg-deb -x $src $out
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp $out/usr/bin/proxmox-auto-install-assistant $out/bin/
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/proxmox-auto-install-assistant \
+      --prefix PATH : ${lib.makeBinPath [ xorriso ]}
+  '';
+
+  meta = with lib; {
+    description = "Proxmox Auto Install Assistant";
+    homepage = "https://www.proxmox.com";
+    license = licenses.agpl3Plus;
+    maintainers = with maintainers; [ alafranque ];
+  };
+}
diff --git a/pkgs/tools/misc/proxmox-auto-install-assistant/package.nix b/pkgs/tools/misc/proxmox-auto-install-assistant/package.nix
deleted file mode 100644
index 1726cf9fb35b..000000000000
--- a/pkgs/tools/misc/proxmox-auto-install-assistant/package.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  dpkg,
-  autoPatchelfHook,
-  libgcc,
-  xorriso,
-  makeWrapper,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "proxmox-auto-install-assistant";
-  version = "8.2.6";
-
-  src = fetchurl {
-    url = "http://download.proxmox.com/debian/pve/dists/bookworm/pve-no-subscription/binary-amd64/proxmox-auto-install-assistant_${version}_amd64.deb";
-    sha256 = "0z222x2pvfs0wz3gcqp5gw8gvrp9jmvkgrydn6rja6xy4rh2a9w4";
-  };
-
-  nativeBuildInputs = [ autoPatchelfHook makeWrapper ];
-  buildInputs = [
-    dpkg
-    libgcc
-    xorriso
-  ];
-
-  unpackPhase = ''
-    dpkg-deb -x $src $out
-  '';
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp $out/usr/bin/proxmox-auto-install-assistant $out/bin/
-  '';
-
-  postFixup = ''
-    wrapProgram $out/bin/proxmox-auto-install-assistant \
-      --prefix PATH : ${lib.makeBinPath [ xorriso ]}
-  '';
-
-  meta = with lib; {
-    description = "Proxmox Auto Install Assistant";
-    homepage = "https://www.proxmox.com";
-    license = licenses.agpl3Plus;
-    maintainers = with maintainers; [ alafranque ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 08fb8e178377..722d0c0ca214 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6080,7 +6080,7 @@ with pkgs;
 
   precice-config-visualizer = callPackage ../tools/misc/precice-config-visualizer { };
 
-  proxmox-auto-install-assistant = callPackage ../tools/misc/proxmox-auto-install-assistant/package.nix { };
+  proxmox-auto-install-assistant = callPackage ../by-name/pr/proxmox-auto-install-assistant/package.nix { };
 
   proxmox-backup-client = callPackage ../applications/backup/proxmox-backup-client { };
 
