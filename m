From: "PopeRigby" <poperigby@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] tacentview: init at 1.0.46
Date: Wed, 11 Sep 2024 19:55:54 +0000
Message-ID: <341239.patch.27a19594dce7@nixpkgs.nixlore.dev>
In-Reply-To: <341239@nixpkgs.nixlore.dev>
References: <341239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341239/commits/27a19594dce7571ab7db6b536981a1c423d7e98a
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tacentview/package.nix | 69 ++++++++++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/ta/tacentview/package.nix

diff --git a/pkgs/by-name/ta/tacentview/package.nix b/pkgs/by-name/ta/tacentview/package.nix
new file mode 100644
index 000000000000..eb72b315e912
--- /dev/null
+++ b/pkgs/by-name/ta/tacentview/package.nix
@@ -0,0 +1,69 @@
+{
+  autoPatchelfHook,
+  cmake,
+  fetchFromGitHub,
+  installShellFiles,
+  lib,
+  libGL,
+  ninja,
+  stdenv,
+  tacent,
+  xorg,
+  zenity,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "tacentview";
+  version = "1.0.46";
+
+  src = fetchFromGitHub {
+    owner = "bluescan";
+    repo = "tacentview";
+    rev = "v${version}";
+    hash = "sha256-d4A26p1hmkYEZ+h6kRbHHr4QmAc3PMe3qYdkeKIRGkU=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    installShellFiles
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    stdenv.cc.cc.lib
+    tacent
+    xorg.libX11
+    xorg.libxcb
+    zenity
+  ];
+
+  runtimeDependencies = [ libGL ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_TACENT" "${tacent.src}")
+    (lib.cmakeBool "PACKAGE_NIX" true)
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    installBin tacentview
+
+    mkdir -p $out/share/tacentview
+    cp -r ../Assets $out/share/tacentview/
+    cp -r ../Linux/deb_template/usr/share/icons $out/share
+    cp -r ../Linux/deb_template/usr/share/applications $out/share
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Image and texture viewer";
+    homepage = "https://github.com/bluescan/tacentview";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ PopeRigby ];
+    mainProgram = "tacentview";
+    platforms = lib.platforms.all;
+  };
+}
