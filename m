From: "Dilip" <igoldlip@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] layan-cursors: init at 2021-08-01
Date: Thu, 20 Feb 2025 05:31:09 +0000
Message-ID: <383559.patch.719b4583863e@nixpkgs.nixlore.dev>
In-Reply-To: <383559@nixpkgs.nixlore.dev>
References: <383559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383559/commits/719b4583863e605c863b77915134a0ce3bd061d0
X-GitHub-Login: idlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/layan-cursors/package.nix | 38 +++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/la/layan-cursors/package.nix

diff --git a/pkgs/by-name/la/layan-cursors/package.nix b/pkgs/by-name/la/layan-cursors/package.nix
new file mode 100644
index 000000000000..c74853a85914
--- /dev/null
+++ b/pkgs/by-name/la/layan-cursors/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "layan-cursors";
+  version = "2021-08-01";
+
+  src = fetchFromGitHub {
+    owner = "vinceliuice";
+    repo = "Layan-cursors";
+    tag = finalAttrs.version;
+    hash = "sha256-Izc5Q3IuM0ryTIdL+GjhRT7JKbznyxS2Fc4pY5dksq4=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -dm 0755 $out/share/icons
+    cp -R dist $out/share/icons/layan-cursors
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Cursor theme inspired by layan gtk theme and based on capitaine-cursors";
+    changelog = "https://github.com/vinceliuice/Layan-cursors/releases/tag/${finalAttrs.version}/CHANGELOG.md";
+    homepage = "https://github.com/vinceliuice/Layan-cursors/";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ idlip ];
+  };
+
+})
