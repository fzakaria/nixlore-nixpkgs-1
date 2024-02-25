From: "Gepardgame" <thomas.degg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] liboprf: init at 0.2.0
Date: Sun, 25 Feb 2024 14:57:55 +0000
Message-ID: <291370.patch.ec6b375816b4@nixpkgs.nixlore.dev>
In-Reply-To: <291370@nixpkgs.nixlore.dev>
References: <291370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291370/commits/ec6b375816b4db744456ad23ecd62ad05f2ff134
X-GitHub-Login: Gepardgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/liboprf/default.nix | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/development/libraries/liboprf/default.nix

diff --git a/pkgs/development/libraries/liboprf/default.nix b/pkgs/development/libraries/liboprf/default.nix
new file mode 100644
index 000000000000..3f17c8941cb2
--- /dev/null
+++ b/pkgs/development/libraries/liboprf/default.nix
@@ -0,0 +1,30 @@
+{ lib, fetchFromGitHub, stdenv, makeWrapper, libsodium }:
+
+stdenv.mkDerivation rec {
+  pname = "liboprf";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "stef";
+    repo = "${pname}";
+    rev = "v${version}";
+    sha256 = "sha256-EHUz86JyKDdAJT+taqnjPfdqaGRNPHS7xqU6YA6jXS4="; 
+  };
+
+  nativeBuildInputs = [ libsodium makeWrapper ];
+  dontConfigure = true;
+
+  buildPhase = ''
+    cd src
+    make'';
+
+  installPhase = ''
+    make install DESTDIR=$out
+  '';
+
+  meta = with lib; {
+    description = "liboprf - library providing OPRF and Threshold OPRF based on libsodium";
+    homepage = "https://github.com/stef/liboprf";
+    license = licenses.lgpl3;
+  };
+}
