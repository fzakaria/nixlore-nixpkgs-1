From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] libmarkdown: init at 25.0.0
Date: Sat, 15 Feb 2025 20:24:49 +0000
Message-ID: <382408.patch.5575b4340a63@nixpkgs.nixlore.dev>
In-Reply-To: <382408@nixpkgs.nixlore.dev>
References: <382408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382408/commits/5575b4340a6311b5a1c8f50931d4a61549507260
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 .../ada-modules/libmarkdown/default.nix       | 41 +++++++++++++++++++
 pkgs/top-level/ada-packages.nix               |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/ada-modules/libmarkdown/default.nix

diff --git a/pkgs/development/ada-modules/libmarkdown/default.nix b/pkgs/development/ada-modules/libmarkdown/default.nix
new file mode 100644
index 000000000000..bbe29a6ae818
--- /dev/null
+++ b/pkgs/development/ada-modules/libmarkdown/default.nix
@@ -0,0 +1,41 @@
+{
+  fetchFromGitHub,
+  gnat,
+  gprbuild,
+  lib,
+  libvss,
+  stdenv,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libmarkdown";
+  version = "25.0.0";
+
+  src = fetchFromGitHub {
+    owner = "AdaCore";
+    repo = "markdown";
+    rev = "v${version}";
+    sha256 = "sha256-kmm1TzlaOEWOZjW4ShBr/rqCQOxPVTKUfApf6oIu+K0=";
+  };
+
+  buildInputs = [
+    libvss
+  ];
+
+  nativeBuildInputs = [
+    gnat
+    gprbuild
+  ];
+
+  makeFlags = [
+    "PREFIX=$(out)"
+  ];
+
+  meta = with lib; {
+    description = "This library provides a markdown parser written in Ada.";
+    homepage = "https://github.com/AdaCore/markdown";
+    maintainers = with maintainers; [ felixsinger ];
+    license = licenses.asl20;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/ada-packages.nix b/pkgs/top-level/ada-packages.nix
index daad3fe02298..8977d755c2ed 100644
--- a/pkgs/top-level/ada-packages.nix
+++ b/pkgs/top-level/ada-packages.nix
@@ -24,6 +24,8 @@ makeScopeWithSplicing' {
 
     libprettier-ada = self.callPackage ../development/ada-modules/libprettier-ada { };
 
+    libmarkdown = self.callPackage ../development/ada-modules/libmarkdown { };
+
     gnatprove = self.callPackage ../development/ada-modules/gnatprove {
       ocamlPackages = pkgs.ocaml-ng.ocamlPackages_4_14;
     };
