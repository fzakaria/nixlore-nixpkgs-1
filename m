From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] librime-octagram: init at 0-unstable-2024-02-05
Date: Fri, 19 Jul 2024 10:26:13 +0000
Message-ID: <328396.patch.0938524f2330@nixpkgs.nixlore.dev>
In-Reply-To: <328396@nixpkgs.nixlore.dev>
References: <328396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328396/commits/0938524f2330747e4f723284e63030cf52f27acc
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librime-octagram/package.nix | 36 ++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/li/librime-octagram/package.nix

diff --git a/pkgs/by-name/li/librime-octagram/package.nix b/pkgs/by-name/li/librime-octagram/package.nix
new file mode 100644
index 000000000000..b1b96d5eea6c
--- /dev/null
+++ b/pkgs/by-name/li/librime-octagram/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "librime-octagram";
+  version = "0-unstable-2024-02-05";
+
+  src = fetchFromGitHub {
+    owner = "lotem";
+    repo = "librime-octagram";
+    rev = "bd12863f45fbbd5c7db06d5ec8be8987b10253bf";
+    hash = "sha256-77g72tee4ahNcu3hfW1Okqr9z8Y6WrPgUhw316O72Ng=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp --archive --verbose * $out
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "RIME essay grammar plugin";
+    homepage = "https://github.com/lotem/librime-octagram";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ azuwis ];
+  };
+}
