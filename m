From: "Dmitry Voronin" <hi@voronind.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] win-max-2-fan-control: init at 0-unstable-2023-02-16
Date: Fri, 20 Dec 2024 03:24:18 +0000
Message-ID: <366704.patch.5f3e996f66d0@nixpkgs.nixlore.dev>
In-Reply-To: <366704@nixpkgs.nixlore.dev>
References: <366704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366704/commits/5f3e996f66d00108a8c53de23c315ab5bbde4b18
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/win-max-2-fan-control/default.nix    | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/tools/misc/win-max-2-fan-control/default.nix

diff --git a/pkgs/tools/misc/win-max-2-fan-control/default.nix b/pkgs/tools/misc/win-max-2-fan-control/default.nix
new file mode 100644
index 000000000000..1da858e20cb2
--- /dev/null
+++ b/pkgs/tools/misc/win-max-2-fan-control/default.nix
@@ -0,0 +1,31 @@
+{
+  fetchFromGitHub,
+  lib,
+  stdenv,
+}:
+stdenv.mkDerivation {
+  pname = "win-max-2-fan-control";
+  version = "0-unstable-2023-02-16";
+
+  src = fetchFromGitHub {
+    owner = "matega";
+    repo = "win-max-2-fan-control";
+    rev = "a9e65011e0b45d0a76fc5307ad2b7b585410dece";
+    hash = "sha256-rU0n+4glTWHWjbvbc7Se0O53g1mVDwBP5SkH4ftwNWk=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 dist/Debug/GNU-Linux/winmax2fancontrol $out/bin/winmax2fancontrol
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Fan control for GPD Win Max 2 under Linux";
+    homepage = "https://github.com/matega/win-max-2-fan-control";
+    license = lib.licenses.gpl3;
+    mainProgram = "winmax2fancontrol";
+    maintainers = with lib.maintainers; [ voronind ];
+    platforms = lib.platforms.linux;
+  };
+}
