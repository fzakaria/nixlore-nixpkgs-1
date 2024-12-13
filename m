From: "NewDawn0" <newdawn.v0.0+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/20] Add up package
Date: Fri, 13 Dec 2024 17:37:32 +0000
Message-ID: <364975.patch.85338823ee8c@nixpkgs.nixlore.dev>
In-Reply-To: <364975@nixpkgs.nixlore.dev>
References: <364975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364975/commits/85338823ee8c6fb715189122c97c7d5804ada61b
X-GitHub-Login: NewDawn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A fast way to cd up n directories
---
 pkgs/by-name/cd/cd-up/package.nix | 36 +++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/cd/cd-up/package.nix

diff --git a/pkgs/by-name/cd/cd-up/package.nix b/pkgs/by-name/cd/cd-up/package.nix
new file mode 100644
index 000000000000..68f86c92884a
--- /dev/null
+++ b/pkgs/by-name/cd/cd-up/package.nix
@@ -0,0 +1,36 @@
+{
+  fetchFromGitHub,
+  gcc,
+  gnumake,
+  lib,
+  stdenv,
+}:
+stdenv.mkDerivation {
+  pname = "up-core";
+  name = "up";
+  version = "1.0.0";
+  src = fetchFromGitHub {
+    owner = "NewDawn0";
+    repo = "up";
+    rev = "1be487a84782bc62593326c35160fa782e2e7d7a";
+    hash = "sha256-Ll6gHuWh2s7ke9Vqlw0H3tdKHIuvIC13TGHHKllEQ54=";
+  };
+  installPhase = ''
+    mkdir -p $out/bin $out/lib
+    cp up-core $out/bin
+    echo "#!/usr/bin/env bash" > $out/lib/SOURCE_ME.sh
+    $out/bin/up-core --init >> $out/lib/SOURCE_ME.sh
+    chmod +x $out/lib/SOURCE_ME.sh
+  '';
+  shellHook = ''
+    source $out/lib/SOURCE_ME.sh
+  '';
+  buildInputs = [gcc gnumake];
+  buildPhase = "make build";
+  meta = with lib; {
+    description = "A fast way to go up relative directories";
+    homepage = "https://github.com/NewDawn0/up";
+    maintainers = with maintainers; [NewDawn0];
+    license = licenses.mit;
+  };
+}
