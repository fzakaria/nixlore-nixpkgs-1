From: =?utf-8?q?Alc=C3=A9_Lafranque?= <alce@lafranque.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Add proxmox-auto-install-assistant package
Date: Sun, 26 May 2024 02:49:31 +0000
Message-ID: <314740.patch.2398d1ab7b38@nixpkgs.nixlore.dev>
In-Reply-To: <314740@nixpkgs.nixlore.dev>
References: <314740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314740/commits/2398d1ab7b38c5325a874f80198b7f578723e633
X-GitHub-Login: alcelafranque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 48 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/tools/misc/proxmox-auto-install-assistant/default.nix

diff --git a/pkgs/tools/misc/proxmox-auto-install-assistant/default.nix b/pkgs/tools/misc/proxmox-auto-install-assistant/default.nix
new file mode 100644
index 000000000000..1726cf9fb35b
--- /dev/null
+++ b/pkgs/tools/misc/proxmox-auto-install-assistant/default.nix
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index acc4b8c93379..2815a9f85f36 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6080,6 +6080,8 @@ with pkgs;
 
   precice-config-visualizer = callPackage ../tools/misc/precice-config-visualizer { };
 
+  proxmox-auto-install-assistant = callPackage ../tools/misc/proxmox-auto-install-assistant { };
+
   proxmox-backup-client = callPackage ../applications/backup/proxmox-backup-client { };
 
   pueue = darwin.apple_sdk_11_0.callPackage ../applications/misc/pueue {
