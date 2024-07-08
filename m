From: "ProggerX" <x@proggers.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bald: init at 1.0.1
Date: Mon, 08 Jul 2024 09:59:11 +0000
Message-ID: <325492.patch.fb107903985f@nixpkgs.nixlore.dev>
In-Reply-To: <325492@nixpkgs.nixlore.dev>
References: <325492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325492/commits/fb107903985f0592703faaf991669a6951f62482
X-GitHub-Login: ProggerX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bald/package.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/ba/bald/package.nix

diff --git a/pkgs/by-name/ba/bald/package.nix b/pkgs/by-name/ba/bald/package.nix
new file mode 100644
index 000000000000..1d471dcf9842
--- /dev/null
+++ b/pkgs/by-name/ba/bald/package.nix
@@ -0,0 +1,26 @@
+{ lib, pkgs, stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  pname = "bald";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "NotBalds";
+    repo = "bald";
+    rev = "v${version}";
+    hash = "sha256-uOuJdtLiijjQDlrI3Ps9Bg7gL8mkDQzDZTiJJeOXE2A=";
+  };
+
+  nativeBuildInputs = with pkgs; [ gnumake gcc ];
+
+  buildPhase = ''make build'';
+  installPhase = ''mkdir -p $out/bin && cp out $out/bin/bald'';
+
+  meta = {
+    description = "Simple C++ project build system";
+    homepage = "https://github.com/NotBalds/bald";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ proggerx ];
+    mainProgram = "bald";
+  };
+}
