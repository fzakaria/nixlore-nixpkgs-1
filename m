From: "Ilia" <istudyatuni@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simple-zsh-nix-shell: init at 0-unstable-2024-12-13
Date: Sun, 26 Jan 2025 10:39:12 +0000
Message-ID: <376935.patch.b0f49863a4d7@nixpkgs.nixlore.dev>
In-Reply-To: <376935@nixpkgs.nixlore.dev>
References: <376935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376935/commits/b0f49863a4d75354a610ba19b6fe147c95e7e697
X-GitHub-Login: istudyatuni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../si/simple-zsh-nix-shell/package.nix       | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/si/simple-zsh-nix-shell/package.nix

diff --git a/pkgs/by-name/si/simple-zsh-nix-shell/package.nix b/pkgs/by-name/si/simple-zsh-nix-shell/package.nix
new file mode 100644
index 000000000000..3ddda1a691a7
--- /dev/null
+++ b/pkgs/by-name/si/simple-zsh-nix-shell/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "simple-zsh-nix-shell";
+  version = "0-unstable-2024-12-13";
+
+  src = fetchFromGitHub {
+    owner = "goolord";
+    repo = "simple-zsh-nix-shell";
+    rev = "f8b82db8b4a4d4a3d31d43697e590207eca29da1";
+    sha256 = "sha256-lOf5IlToVvh8VqmGthwT2yAhSNxd/0sO2Edzpgh24Ao=";
+  };
+
+  strictDeps = true;
+  dontBuild = true;
+
+  installPhase = ''
+    install -D *.{sh,zsh} -t $out/share/simple-zsh-nix-shell
+  '';
+
+  meta = {
+    description = "Zsh plugin that lets you use zsh in nix shells";
+    homepage = "https://github.com/goolord/simple-zsh-nix-shell";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ istudyatuni ];
+  };
+}
