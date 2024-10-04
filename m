From: "Ilia" <istudyatuni@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gruvbox-kvantum: init at 1.1
Date: Fri, 04 Oct 2024 18:51:08 +0000
Message-ID: <346494.patch.4e0dbd3f396a@nixpkgs.nixlore.dev>
In-Reply-To: <346494@nixpkgs.nixlore.dev>
References: <346494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346494/commits/4e0dbd3f396aba5f980aea5d13c2b4f45a11441e
X-GitHub-Login: istudyatuni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gruvbox-kvantum/package.nix | 47 +++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/gr/gruvbox-kvantum/package.nix

diff --git a/pkgs/by-name/gr/gruvbox-kvantum/package.nix b/pkgs/by-name/gr/gruvbox-kvantum/package.nix
new file mode 100644
index 000000000000..160166fd39ab
--- /dev/null
+++ b/pkgs/by-name/gr/gruvbox-kvantum/package.nix
@@ -0,0 +1,47 @@
+{
+  stdenvNoCC,
+  fetchFromGitHub,
+  lib,
+  variant ? "Gruvbox-Dark-Brown",
+}:
+let
+  pname = "gruvbox-kvantum";
+in
+lib.checkListOfEnum "${pname}: variant"
+  [
+    "Gruvbox-Dark-Blue"
+    "Gruvbox-Dark-Brown"
+    "Gruvbox-Dark-Green"
+    "Gruvbox_Light_Blue"
+    "Gruvbox_Light_Brown"
+    "Gruvbox_Light_Green"
+  ]
+  [ variant ]
+
+  stdenvNoCC.mkDerivation
+  {
+    inherit pname;
+    version = "1.1";
+
+    src = fetchFromGitHub {
+      owner = "sachnr";
+      repo = "gruvbox-kvantum-themes";
+      rev = "f47670be407c1f07c64890ad53884ee9977a7db1";
+      sha256 = "sha256-u2J4Zf9HuMjNCt3qVpgEffkytl/t277FzOvWL8Nm8os=";
+    };
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out/share/Kvantum
+      cp -a "${variant}" $out/share/Kvantum
+      runHook postInstall
+    '';
+
+    meta = {
+      description = "Gruvbox themes for kvantum";
+      homepage = "https://github.com/sachnr/gruvbox-kvantum-themes";
+      license = lib.licenses.gpl3;
+      platforms = lib.platforms.linux;
+      maintainers = with lib.maintainers; [ istudyatuni ];
+    };
+  }
