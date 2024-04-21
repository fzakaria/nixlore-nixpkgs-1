From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ts3-crosstalk: init at 1.6.3.111601-unstable-2024-04-22
Date: Sun, 21 Apr 2024 22:11:09 +0000
Message-ID: <305852.patch.f288fd84421c@nixpkgs.nixlore.dev>
In-Reply-To: <305852@nixpkgs.nixlore.dev>
References: <305852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305852/commits/f288fd84421c42decb7e4e09c078b07bb6c6c0ca
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/ts3-crosstalk/package.nix | 53 +++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/ts/ts3-crosstalk/package.nix

diff --git a/pkgs/by-name/ts/ts3-crosstalk/package.nix b/pkgs/by-name/ts/ts3-crosstalk/package.nix
new file mode 100644
index 000000000000..a8d78de162b8
--- /dev/null
+++ b/pkgs/by-name/ts/ts3-crosstalk/package.nix
@@ -0,0 +1,53 @@
+{ lib
+, gcc13Stdenv
+, fetchFromGitHub
+, cmake
+, qt5
+}:
+
+# Barely compiles with GCC 13; might compile with newer ones with a little effort.
+gcc13Stdenv.mkDerivation {
+  pname = "ts3-crosstalk";
+  version = "1.6.3.111601-unstable-2024-04-22";
+
+  src = fetchFromGitHub {
+    # Upstream is unresponsive, so until # https://github.com/thorwe/CrossTalk/pull/60
+    # is merged, point at my(@Atemu) fork
+    owner = "Atemu";
+    repo = "CrossTalk";
+    rev = "75b9194d2ad19b7bc38a61562db0fa9d9fc0f011";
+    hash = "sha256-PVOsyeaG2FCp5DbgK+LOuPSeMwDdnXYSegJR4/tE+IA=";
+    fetchSubmodules = true;
+  };
+
+  outputs = [ "ts3_plugin" "out" ];
+
+  env.NIX_CFLAGS_COMPILE = "-fpermissive";
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [ qt5.qtbase ];
+
+  installPhase = ''
+    runHook preInstall
+
+    echo "Use `teamspeak_client.override { ts3Plugins = [ pkgs.ts3-crosstalk ]; }`" > $out
+
+    install libCrossTalk.so -Dt $ts3_plugin/
+
+    runHook postInstall
+  '';
+
+  dontWrapQtApps = true;
+
+  meta = {
+    description = "A Teamspeak 3 plugin that enhances the general audio experience and provides advanced features for commanders";
+    homepage = "https://github.com/thorwe/CrossTalk";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ atemu ];
+    mainProgram = "ts3-crosstalk";
+    platforms = lib.platforms.all;
+  };
+}
