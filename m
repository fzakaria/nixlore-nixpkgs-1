From: "zenmaya" <maya@zenmaya.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gssp-recoll: init at 1.1.3
Date: Tue, 27 May 2025 13:01:48 +0000
Message-ID: <411382.patch.d7b7a0d16ecf@nixpkgs.nixlore.dev>
In-Reply-To: <411382@nixpkgs.nixlore.dev>
References: <411382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411382/commits/d7b7a0d16ecf4e031e7a15db11b0619972417172
X-GitHub-Login: zenMaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gssp-recoll: init at 1.1.3
---
 pkgs/by-name/gs/gssp-recoll/package.nix | 45 +++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/gs/gssp-recoll/package.nix

diff --git a/pkgs/by-name/gs/gssp-recoll/package.nix b/pkgs/by-name/gs/gssp-recoll/package.nix
new file mode 100644
index 000000000000..f4e166de4c35
--- /dev/null
+++ b/pkgs/by-name/gs/gssp-recoll/package.nix
@@ -0,0 +1,45 @@
+{
+  fetchurl,
+  stdenv,
+  lib,
+  python3,
+  gnome-shell,
+  wrapGAppsNoGuiHook,
+  gobject-introspection,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gssp-recoll";
+  version = "1.1.3";
+  src = fetchurl {
+    url = "https://www.recoll.org/downloads/src/gssp-recoll-${finalAttrs.version}.tar.gz";
+    hash = "sha256-HmEEPUNoI7aTEnl2JlpyiK3/y/pVix40iVKE6wBkW9I=";
+  };
+  # patch the path to the dbus interface file
+  postPatch = ''
+    substituteInPlace gssp-recoll.py \
+      --replace '/usr/share/dbus-1/interfaces/org.gnome.ShellSearchProvider2.xml' \
+      '${gnome-shell}/share/dbus-1/interfaces/org.gnome.ShellSearchProvider2.xml'
+  '';
+  buildInputs = [
+    (python3.withPackages (ps: [
+      ps.recoll
+      ps.pygobject3
+      ps.pydbus
+    ]))
+  ];
+  # as a gnome application, it needs to be wrapped
+  # with wrapGAppsNoGuiHook and gobject-introspection added as an input
+  nativeBuildInputs = [
+    wrapGAppsNoGuiHook
+    gobject-introspection
+  ];
+  meta = {
+    description = "GNOME Shell Search Provider for Recoll";
+    homepage = "https://www.recoll.org";
+    downloadPage = "https://www.recoll.org/pages/download.html";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "gssp-recoll.py";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ zenmaya ];
+  };
+})
