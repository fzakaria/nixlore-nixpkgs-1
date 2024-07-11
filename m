From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/19] piped-frontend: init at 0-unstable-2024-07-09
Date: Thu, 11 Jul 2024 02:34:10 +0000
Message-ID: <326238.patch.22f57d92cc75@nixpkgs.nixlore.dev>
In-Reply-To: <326238@nixpkgs.nixlore.dev>
References: <326238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326238/commits/22f57d92cc75b7eb8bcccc9cc8a446a690fc951f
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/piped-frontend/package.nix | 57 ++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/pi/piped-frontend/package.nix

diff --git a/pkgs/by-name/pi/piped-frontend/package.nix b/pkgs/by-name/pi/piped-frontend/package.nix
new file mode 100644
index 000000000000..27973be13a09
--- /dev/null
+++ b/pkgs/by-name/pi/piped-frontend/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nodejs,
+  pnpm,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "piped";
+  version = "0-unstable-2024-07-09";
+
+  src = fetchFromGitHub {
+    owner = "TeamPiped";
+    repo = "Piped";
+    rev = "174a4cc86cc5790c47443fc4f35d41360bef99b0";
+    hash = "sha256-HKzwnhMBRFz4Ed7m+bg5c3g0ZtHvoquo6vvXLAnlhWU=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpm.configHook
+  ];
+
+  pnpmDeps = pnpm.fetchDeps {
+    inherit pname version src;
+    hash = "sha256-zMrftk8gd0t+2bQMEgEHucXkROUfUpKb8Nssj5/C56s=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -r ./dist $out
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch=master" ]; };
+
+  meta = with lib; {
+    description = "An alternative privacy-friendly YouTube frontend which is efficient by design";
+    homepage = "https://github.com/TeamPiped/Piped/";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ ];
+    mainProgram = "piped";
+    platforms = platforms.all;
+  };
+}
