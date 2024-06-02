From: "mimvoid" <mimvoid@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] catppuccin-grub: init at 1.0.0
Date: Sun, 02 Jun 2024 22:38:17 +0000
Message-ID: <316752.patch.524cca3578e5@nixpkgs.nixlore.dev>
In-Reply-To: <316752@nixpkgs.nixlore.dev>
References: <316752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316752/commits/524cca3578e5b3d9fa3ef7ba80a57eb69e51c8d9
X-GitHub-Login: mimvoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maintainers: add mimvoid

catppuccin-grub: init at 1.0.0

	modified:   pkgs/by-name/ca/catppuccin-grub/package.nix
---
 pkgs/by-name/ca/catppuccin-grub/package.nix | 37 +++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ca/catppuccin-grub/package.nix

diff --git a/pkgs/by-name/ca/catppuccin-grub/package.nix b/pkgs/by-name/ca/catppuccin-grub/package.nix
new file mode 100644
index 000000000000..7c3a16348e9b
--- /dev/null
+++ b/pkgs/by-name/ca/catppuccin-grub/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  flavor ? "mocha", # override with your chosen flavor
+}:
+let
+  version = "1.0.0";
+in
+stdenvNoCC.mkDerivation {
+  pname = "catppuccin-grub";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "catppuccin";
+    repo = "grub";
+    rev = "v${version}";
+    hash = "sha256-/bSolCta8GCZ4lP0u5NVqYQ9Y3ZooYCNdTwORNvR7M0=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/
+    cp -r src/catppuccin-${flavor}-grub-theme/* "$out/"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Soothing pastel theme for GRUB";
+    homepage = "https://github.com/catppuccin/grub";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [isabelroses mimvoid];
+    platforms = lib.platforms.linux;
+  };
+}
