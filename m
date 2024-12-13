From: "NewDawn0" <newdawn.v0.0+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/20] Add ex package
Date: Fri, 13 Dec 2024 17:37:37 +0000
Message-ID: <364975.patch.6b842f1e0d30@nixpkgs.nixlore.dev>
In-Reply-To: <364975@nixpkgs.nixlore.dev>
References: <364975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364975/commits/6b842f1e0d303a6a872d470860e42f97e64de098
X-GitHub-Login: NewDawn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A wrapper to extract common archive types
---
 pkgs/by-name/ex/extract/package.nix | 34 +++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/ex/extract/package.nix

diff --git a/pkgs/by-name/ex/extract/package.nix b/pkgs/by-name/ex/extract/package.nix
new file mode 100644
index 000000000000..83236578dcc5
--- /dev/null
+++ b/pkgs/by-name/ex/extract/package.nix
@@ -0,0 +1,34 @@
+{
+  fetchFromGitHub,
+  gnutar,
+  gzip,
+  lib,
+  libarchive,
+  p7zip,
+  stdenv,
+  unzip,
+  zstd,
+}: let
+  src = fetchFromGitHub {
+    owner = "NewDawn0";
+    repo = "ex";
+    rev = "136389950b0f60de5c84b5535663c237da7f0908";
+    hash = "sha256-XDCBlaWTreKd3R10njsrhv7j0/OIsco7tcFjeG85mpE=";
+  };
+in
+  stdenv.mkDerivation {
+    pname = "ex";
+    version = "1.0.0";
+    inherit src;
+    propagatedBuildInputs = [gnutar gzip libarchive p7zip unzip zstd];
+    installPhase = ''
+      mkdir -p "$out/bin";
+      cp "${src}/ex" $out/bin/ex
+    '';
+    meta = with lib; {
+      description = "A wrapper around extracting common archive formats";
+      homepage = "https://github.com/NewDawn0/ex";
+      license = licenses.mit;
+      maintainers = [NewDawn0];
+    };
+  }
