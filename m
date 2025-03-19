From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] chrome-pak-customizer: init at 2.0-unstable-2021-06-24
Date: Wed, 19 Mar 2025 18:13:16 +0000
Message-ID: <391343.patch.58d181d4235b@nixpkgs.nixlore.dev>
In-Reply-To: <391343@nixpkgs.nixlore.dev>
References: <391343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391343/commits/58d181d4235b2b876a228329d30d6c6f38c93b7e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ch/chrome-pak-customizer/package.nix      | 45 +++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/ch/chrome-pak-customizer/package.nix

diff --git a/pkgs/by-name/ch/chrome-pak-customizer/package.nix b/pkgs/by-name/ch/chrome-pak-customizer/package.nix
new file mode 100644
index 000000000000..26f5711143f6
--- /dev/null
+++ b/pkgs/by-name/ch/chrome-pak-customizer/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  installShellFiles,
+  cmake,
+  ninja,
+}:
+
+stdenv.mkDerivation {
+  pname = "chrome-pak-customizer";
+  version = "2.0-unstable-2021-06-24";
+
+  src = fetchFromGitHub {
+    owner = "myfreeer";
+    repo = "chrome-pak-customizer";
+    rev = "bfabc033207ebbd6e0017ce99500d3e379a0a3f6";
+    hash = "sha256-MCGLbHSUPcO1nMUYCqRws4+hLGEaNjX9oqGzixw8VWY=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    installShellFiles
+  ];
+
+  cmakeFlags = [ (lib.cmakeBool "LGPL" false) ];
+
+  installPhase = ''
+    runHook preInstall
+
+    installBin pak
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Simple batch tool to customize pak files in chrome or chromium-based browser";
+    homepage = "https://github.com/myfreeer/chrome-pak-customizer";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+    mainProgram = "pak";
+    platforms = lib.platforms.all;
+  };
+}
