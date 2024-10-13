From: "thomaslepoix" <thomas.lepoix@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] qucsator-rf: init at 1.0.3
Date: Sun, 13 Oct 2024 18:50:03 +0000
Message-ID: <348331.patch.833cac9d9019@nixpkgs.nixlore.dev>
In-Reply-To: <348331@nixpkgs.nixlore.dev>
References: <348331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348331/commits/833cac9d901994c5edc15f9992e6af5fa4404589
X-GitHub-Login: thomaslepoix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/qucsator-rf/package.nix | 48 +++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/qu/qucsator-rf/package.nix

diff --git a/pkgs/by-name/qu/qucsator-rf/package.nix b/pkgs/by-name/qu/qucsator-rf/package.nix
new file mode 100644
index 000000000000..3667d84b280f
--- /dev/null
+++ b/pkgs/by-name/qu/qucsator-rf/package.nix
@@ -0,0 +1,48 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  bison,
+  flex,
+  dos2unix,
+  gperf,
+  adms,
+  withAdms ? false,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "qucsator-rf";
+  version = "1.0.3";
+
+  src = fetchFromGitHub {
+    owner = "ra3xdh";
+    repo = "qucsator_rf";
+    rev = version;
+    hash = "sha256-IvB4CTvK6x4wwUXMoXIqBku1Hh9em6ITTpwFllYsTEg=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    flex
+    bison
+    gperf
+    dos2unix
+  ];
+
+  buildInputs = lib.optionals withAdms [ adms ];
+
+  cmakeFlags = [
+    "-DBISON_DIR=${bison}/bin"
+    (lib.cmakeBool "WITH_ADMS" withAdms)
+  ];
+
+  meta = {
+    description = "RF circuit simulation kernel for Qucs-S";
+    homepage = "https://github.com/ra3xdh/qucsator_rf";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "qucsator_rf";
+    maintainers = with lib.maintainers; [ thomaslepoix ];
+    platforms = lib.platforms.linux;
+  };
+}
