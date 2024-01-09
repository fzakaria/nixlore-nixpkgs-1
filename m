From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensuperclone: init at 2.4.1
Date: Tue, 09 Jan 2024 20:47:31 +0000
Message-ID: <279900.patch.712b3988accf@nixpkgs.nixlore.dev>
In-Reply-To: <279900@nixpkgs.nixlore.dev>
References: <279900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279900/commits/712b3988accf352584e8b7dc6b33d219b97f9c20
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opensuperclone/package.nix | 53 ++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/op/opensuperclone/package.nix

diff --git a/pkgs/by-name/op/opensuperclone/package.nix b/pkgs/by-name/op/opensuperclone/package.nix
new file mode 100644
index 000000000000..3dcc5fa6e360
--- /dev/null
+++ b/pkgs/by-name/op/opensuperclone/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  unixtools,
+  wrapGAppsHook3,
+  gettext,
+  gtk3,
+  libconfig,
+  libusb1,
+  libusb-compat-0_1,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "opensuperclone";
+  version = "2.4.1";
+
+  src = fetchFromGitHub {
+    owner = "ISpillMyDrink";
+    repo = "OpenSuperClone";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-vkN+Y8aCyf7jPSxf0O0mfYWtaL9XnDqgjBIUWbGPFH4=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    unixtools.xxd
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    gettext
+    gtk3
+    libconfig
+    libusb1
+    libusb-compat-0_1
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "GIT_REVISION" "nixpkgs")
+  ];
+
+  meta = {
+    description = "Powerful data recovery utility for Linux with many advanced features";
+    homepage = "https://github.com/ISpillMyDrink/OpenSuperClone";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ tomasajt ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
