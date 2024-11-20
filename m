From: "Henriquelay" <37563861+Henriquelay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] factorio_achievement_enable_linux: init at v1.3
Date: Wed, 20 Nov 2024 00:02:27 +0000
Message-ID: <357431.patch.91375b6298c2@nixpkgs.nixlore.dev>
In-Reply-To: <357431@nixpkgs.nixlore.dev>
References: <357431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357431/commits/91375b6298c2adae9cbab30c4d056887e27977e2
X-GitHub-Login: Henriquelay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/fa/factorio_achievement_enabler_linux/package.nix

diff --git a/pkgs/by-name/fa/factorio_achievement_enabler_linux/package.nix b/pkgs/by-name/fa/factorio_achievement_enabler_linux/package.nix
new file mode 100644
index 000000000000..a348c92c11af
--- /dev/null
+++ b/pkgs/by-name/fa/factorio_achievement_enabler_linux/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "factorio_achievement_enabler_linux";
+  version = "1.3";
+
+  src = fetchFromGitHub {
+    owner = "UnlegitSenpaii";
+    repo = "FAE_Linux";
+    rev = "v${version}";
+    hash = "sha256-lm/s9rc4/2TIT2mzIPwdFoPB9GZm4qluK2yVoL7KwnE";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 out/bin/FAE_Linux $out/bin/fae_linux
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Factorio Achievement Enabler for Linux";
+    homepage = "https://github.com/UnlegitSenpaii/FAE_Linux";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ henriquelay ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "fae_linux";
+  };
+}
