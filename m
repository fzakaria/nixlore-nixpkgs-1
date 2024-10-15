From: "Shiphan" <140245703+Shiphan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fcitx5-mcbopomofo: init at 2.7
Date: Tue, 15 Oct 2024 07:31:48 +0000
Message-ID: <348712.patch.9f766d186d83@nixpkgs.nixlore.dev>
In-Reply-To: <348712@nixpkgs.nixlore.dev>
References: <348712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348712/commits/9f766d186d83d390acc1eaf8d9685143588362bf
X-GitHub-Login: Shiphan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openvanilla/fcitx5-mcbopomofo/releases/tag/2.7
---
 pkgs/by-name/fc/fcitx5-mcbopomofo/package.nix | 54 +++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/fc/fcitx5-mcbopomofo/package.nix

diff --git a/pkgs/by-name/fc/fcitx5-mcbopomofo/package.nix b/pkgs/by-name/fc/fcitx5-mcbopomofo/package.nix
new file mode 100644
index 000000000000..59df795afaf8
--- /dev/null
+++ b/pkgs/by-name/fc/fcitx5-mcbopomofo/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  extra-cmake-modules,
+  gettext,
+  json_c,
+  icu,
+  fmt,
+  gtest,
+  fcitx5,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "fcitx5-mcbopomofo";
+  version = "2.7";
+
+  src = fetchFromGitHub {
+    owner = "openvanilla";
+    repo = "fcitx5-mcbopomofo";
+    rev = version;
+    hash = "sha256-7AuH/Ns5syMmcGeIPxi0KepMn2VzOnqopqKuQ2zxucc=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    gettext
+    json_c
+    icu
+    fmt
+    gtest
+  ];
+
+  buildInputs = [
+    fcitx5
+  ];
+
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE=Release"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "McBopomofo for fcitx5";
+    homepage = "https://github.com/openvanilla/fcitx5-mcbopomofo";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ shiphan ];
+    platforms = lib.platforms.linux;
+  };
+}
