From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frog-protocols: init at 0.01-unstable-2024-09-25
Date: Wed, 25 Sep 2024 19:57:01 +0000
Message-ID: <344515.patch.64ac27b97fcd@nixpkgs.nixlore.dev>
In-Reply-To: <344515@nixpkgs.nixlore.dev>
References: <344515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344515/commits/64ac27b97fcd94a098e4cb979f49c6ead538a6b6
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/fr/frog-protocols/package.nix | 43 ++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/fr/frog-protocols/package.nix

diff --git a/pkgs/by-name/fr/frog-protocols/package.nix b/pkgs/by-name/fr/frog-protocols/package.nix
new file mode 100644
index 000000000000..e9bc5e87fe79
--- /dev/null
+++ b/pkgs/by-name/fr/frog-protocols/package.nix
@@ -0,0 +1,43 @@
+{
+  fetchFromGitHub,
+  lib,
+  meson,
+  ninja,
+  nix-update-script,
+  stdenv,
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "frog-protocols";
+  version = "0.01-unstable-2024-09-25";
+
+  src = fetchFromGitHub {
+    owner = "misyltoad";
+    repo = "frog-protocols";
+    rev = "17be81da707722b4f907c5287def442351b219b0";
+    hash = "sha256-N8a+o5I7CRoONCvjMHVmPkJTVncczuFVRHEtMFzMzss=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
+  };
+
+  meta = {
+    description = "Wayland protocols but much more iterative";
+    homepage = "https://github.com/misyltoad/frog-protocols";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      getchoo
+      Scrumplex
+    ];
+    platforms = lib.platforms.all;
+    pkgConfigModules = [ "frog-protocols" ];
+  };
+})
