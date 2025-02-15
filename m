From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] libprettier-ada: init at 25.0.0
Date: Sat, 15 Feb 2025 20:24:48 +0000
Message-ID: <382408.patch.d88941d001d6@nixpkgs.nixlore.dev>
In-Reply-To: <382408@nixpkgs.nixlore.dev>
References: <382408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382408/commits/d88941d001d6a8cde4343b3945dc19e492cf2db8
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 .../ada-modules/libprettier-ada/default.nix   | 44 +++++++++++++++++++
 pkgs/top-level/ada-packages.nix               |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/ada-modules/libprettier-ada/default.nix

diff --git a/pkgs/development/ada-modules/libprettier-ada/default.nix b/pkgs/development/ada-modules/libprettier-ada/default.nix
new file mode 100644
index 000000000000..ca4421eb20ba
--- /dev/null
+++ b/pkgs/development/ada-modules/libprettier-ada/default.nix
@@ -0,0 +1,44 @@
+{
+  fetchFromGitHub,
+  gnat,
+  gnatcoll-core,
+  gprbuild,
+  lib,
+  libvss,
+  stdenv,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libprettier-ada";
+  version = "25.0.0";
+
+  src = fetchFromGitHub {
+    owner = "AdaCore";
+    repo = "prettier-ada";
+    rev = "v${version}";
+    sha256 = "sha256-E8oKHATRkED2VNTBaqJVabb7p8rBxmCqr90LZNHudko=";
+  };
+
+  buildInputs = [
+    gnatcoll-core
+    libvss
+  ];
+
+  nativeBuildInputs = [
+    gnat
+    gprbuild
+  ];
+
+  makeFlags = [
+    "BUILD_MODE=prod"
+    "PREFIX=$(out)"
+  ];
+
+  meta = with lib; {
+    description = "This library allows users to build their own Prettier documents and format it.";
+    homepage = "https://github.com/AdaCore/prettier-ada";
+    maintainers = with maintainers; [ felixsinger ];
+    license = licenses.asl20;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/ada-packages.nix b/pkgs/top-level/ada-packages.nix
index 8c7cbadd0613..daad3fe02298 100644
--- a/pkgs/top-level/ada-packages.nix
+++ b/pkgs/top-level/ada-packages.nix
@@ -22,6 +22,8 @@ makeScopeWithSplicing' {
 
     libvss = self.callPackage ../development/ada-modules/libvss { };
 
+    libprettier-ada = self.callPackage ../development/ada-modules/libprettier-ada { };
+
     gnatprove = self.callPackage ../development/ada-modules/gnatprove {
       ocamlPackages = pkgs.ocaml-ng.ocamlPackages_4_14;
     };
