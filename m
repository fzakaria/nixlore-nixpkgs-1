From: "udontur" <h@hadrian.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] ossdmk: init 1.0.2
Date: Mon, 21 Apr 2025 09:22:06 +0000
Message-ID: <400495.patch.4e6d40114f8a@nixpkgs.nixlore.dev>
In-Reply-To: <400495@nixpkgs.nixlore.dev>
References: <400495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400495/commits/4e6d40114f8ae75fc32f6267a7bd20b6db199b5f
X-GitHub-Login: hhei48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/ossdmk/package.nix | 31 ++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/os/ossdmk/package.nix

diff --git a/pkgs/by-name/os/ossdmk/package.nix b/pkgs/by-name/os/ossdmk/package.nix
new file mode 100644
index 000000000000..cd649bc526e8
--- /dev/null
+++ b/pkgs/by-name/os/ossdmk/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ossdmk";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "udontur";
+    repo = "ossdmk";
+    rev = "v${version}";
+    hash = "sha256-QF3VJHxkw4K4BjpaL0+OA02cU9mSpLQkI70kBgxkGH0=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -r ./ossdmk $out/bin/ossdmk
+  '';
+
+  meta = {
+    description = "Ontario Secondary School Diploma (OSSD) Mark Calculator CLI Tool";
+    homepage = "https://github.com/udontur/ossdmk";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ udontur ];
+    mainProgram = "ossdmk";
+    platforms = lib.platforms.linux;
+  };
+}
