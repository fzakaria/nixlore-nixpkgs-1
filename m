From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/29] added temp-throttle package
Date: Fri, 26 Apr 2024 21:48:49 +0000
Message-ID: <307074.patch.ca297c16b612@nixpkgs.nixlore.dev>
In-Reply-To: <307074@nixpkgs.nixlore.dev>
References: <307074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307074/commits/ca297c16b612a4124178eeaaab3ab4fb8bd718fa
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/te/package.nix

diff --git a/pkgs/by-name/te/package.nix b/pkgs/by-name/te/package.nix
new file mode 100644
index 000000000000..9269409e9621
--- /dev/null
+++ b/pkgs/by-name/te/package.nix
@@ -0,0 +1,27 @@
+{ lib, stdenv,  pkgs ? import <nixpkgs> {} }:
+
+pkgs.stdenv.mkDerivation {
+  pname = "temp-throttle";
+  version = "3.01";
+  src = pkgs.fetchFromGitHub {
+    owner = "Sepero";
+    repo = "temp-throttle";
+    rev = "fd4a429a3cba0eb980f91c81e9ef5bd70f4d94c2";
+    sha256 = "sha256-dprVBzjLbytCb6eo656XWjF0klMy3zej7FCI9fUYAmg=";
+  };
+  meta = with lib; {
+    homepage = "https://github.com/Sepero/temp-throttle";
+    description = "Linux shell script for throttling system CPU frequency based on a desired maximum temperature";
+    mainProgram = "temp-throttle";
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ Sepero ];
+  };
+
+  installPhase = ''
+    mkdir -p $out/bin $out/etc
+    cp usr/sbin/temp-throttle $out/bin/
+    cp etc/temp-throttle.conf $out/etc/temp-throttle.conf.example
+  '';
+}
+
