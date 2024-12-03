From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minimal-grub-theme: init at 0.3.0
Date: Tue, 03 Dec 2024 03:13:46 +0000
Message-ID: <361311.patch.f7c9f1aa799a@nixpkgs.nixlore.dev>
In-Reply-To: <361311@nixpkgs.nixlore.dev>
References: <361311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361311/commits/f7c9f1aa799aa79da47743896620da726927e978
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/mi/minimal-grub-theme/package.nix | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/mi/minimal-grub-theme/package.nix

diff --git a/pkgs/by-name/mi/minimal-grub-theme/package.nix b/pkgs/by-name/mi/minimal-grub-theme/package.nix
new file mode 100644
index 000000000000..70e9c51d096c
--- /dev/null
+++ b/pkgs/by-name/mi/minimal-grub-theme/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "minimal-grub-theme";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "tomdewildt";
+    repo = "minimal-grub-theme";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-CegLznlW+UJZbVe+WG/S8tREFdw0aq3flGvJeDrLWK0=";
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/
+
+    cp -r minimal/icons minimal/theme.txt minimal/*.png $out/
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Minimalistic GRUB theme insipired by primitivistical and vimix";
+    homepage = "https://github.com/tomdewildt/minimal-grub-theme";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ azuwis ];
+    platforms = lib.platforms.linux;
+  };
+})
