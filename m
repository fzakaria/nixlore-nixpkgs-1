From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lasuite-meet-frontend: init at 0.1.27
Date: Fri, 16 May 2025 22:03:33 +0000
Message-ID: <407742.patch.697c8050d004@nixpkgs.nixlore.dev>
In-Reply-To: <407742@nixpkgs.nixlore.dev>
References: <407742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407742/commits/697c8050d00462bc9c5b78fd0958e8065607a139
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../la/lasuite-meet-frontend/package.nix      | 51 +++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/la/lasuite-meet-frontend/package.nix

diff --git a/pkgs/by-name/la/lasuite-meet-frontend/package.nix b/pkgs/by-name/la/lasuite-meet-frontend/package.nix
new file mode 100644
index 000000000000..62735ff11cee
--- /dev/null
+++ b/pkgs/by-name/la/lasuite-meet-frontend/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  buildNpmPackage,
+}:
+
+buildNpmPackage rec {
+  pname = "lasuite-meet-frontend";
+  version = "0.1.27";
+
+  src = fetchFromGitHub {
+    owner = "suitenumerique";
+    repo = "meet";
+    tag = "v${version}";
+    hash = "sha256-EMhsQPrONaQmNJ/FFoYlP5KKXT8vm7LwUHmEZd0oZeE=";
+  };
+
+  sourceRoot = "source/src/frontend";
+
+  npmDeps = fetchNpmDeps {
+    inherit version src;
+    sourceRoot = "source/src/frontend";
+    hash = "sha256-7wXzcn6aGAkRUOCI6MU0AlPGngBWJtdbAfnZZDaMWec=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    npm run build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -r dist $out
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Open source alternative to Google Meet and Zoom powered by LiveKit: HD video calls, screen sharing, and chat features. Built with Django and React";
+    homepage = "https://github.com/suitenumerique/meet";
+    changelog = "https://github.com/suitenumerique/meet/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ soyouzpanda ];
+    platforms = lib.platforms.all;
+  };
+}
