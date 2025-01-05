From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] veroroute: init at 2.39
Date: Sun, 05 Jan 2025 18:47:41 +0000
Message-ID: <371217.patch.87869ae96010@nixpkgs.nixlore.dev>
In-Reply-To: <371217@nixpkgs.nixlore.dev>
References: <371217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371217/commits/87869ae96010bafe9e889b0aa553c617e5372f07
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/veroroute/package.nix | 44 +++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/ve/veroroute/package.nix

diff --git a/pkgs/by-name/ve/veroroute/package.nix b/pkgs/by-name/ve/veroroute/package.nix
new file mode 100644
index 000000000000..a46c3fe7b479
--- /dev/null
+++ b/pkgs/by-name/ve/veroroute/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  fetchsvn,
+  qt5,
+}:
+
+let
+  inherit (qt5) qmake wrapQtAppsHook;
+in
+stdenv.mkDerivation {
+  pname = "veroroute";
+  version = "2.39";
+
+  src = fetchsvn {
+    url = "https://svn.code.sf.net/p/veroroute/code/trunk";
+    rev = "660";
+    hash = "sha256-5H1eU0ymzsFUShpAEAebGM2eRhKqeZPCzW60W24WG64=";
+  };
+
+  qmakeFlags = [ "src/veroroute.pro" ];
+
+  nativeBuildInputs = [
+    qmake
+    wrapQtAppsHook
+  ];
+
+  postInstall = ''
+    mkdir $out/bin
+    install -Dm755 veroroute $out/bin
+  '';
+
+  meta = {
+    homepage = "https://sourceforge.net/projects/veroroute/";
+    description = "Qt based electronics layout and routing application";
+    longDescription = ''
+      Qt based Veroboard, Perfboard, and PCB layout and routing application
+    '';
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.unix;
+    mainProgram = "veroroute";
+    maintainers = with lib.maintainers; [ gm6k ];
+  };
+}
