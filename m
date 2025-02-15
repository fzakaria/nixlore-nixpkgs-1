From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] libspawn: init at 25.0.0
Date: Sat, 15 Feb 2025 20:24:51 +0000
Message-ID: <382408.patch.102613a03e9d@nixpkgs.nixlore.dev>
In-Reply-To: <382408@nixpkgs.nixlore.dev>
References: <382408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382408/commits/102613a03e9d48a25318dbe4dcd821fea510f504
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 .../ada-modules/libspawn/default.nix          | 37 +++++++++++++++++++
 pkgs/top-level/ada-packages.nix               |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/ada-modules/libspawn/default.nix

diff --git a/pkgs/development/ada-modules/libspawn/default.nix b/pkgs/development/ada-modules/libspawn/default.nix
new file mode 100644
index 000000000000..ab54dc072584
--- /dev/null
+++ b/pkgs/development/ada-modules/libspawn/default.nix
@@ -0,0 +1,37 @@
+{
+  fetchFromGitHub,
+  gnat,
+  gprbuild,
+  lib,
+  stdenv,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libspawn";
+  version = "25.0.0";
+
+  src = fetchFromGitHub {
+    owner = "AdaCore";
+    repo = "spawn";
+    rev = "v${version}";
+    sha256 = "sha256-XD5orxMGXFBVvc9UjSLXGb0yP5tDGNubykQ1b0B9o/k=";
+  };
+
+  nativeBuildInputs = [
+    gnat
+    gprbuild
+  ];
+
+  makeFlags = [
+    "PREFIX=$(out)"
+    "all"
+  ];
+
+  meta = with lib; {
+    description = "This library provides simple API to spawn processes and communicate with them.";
+    homepage = "https://github.com/AdaCore/spawn";
+    maintainers = with maintainers; [ felixsinger ];
+    license = licenses.asl20;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/ada-packages.nix b/pkgs/top-level/ada-packages.nix
index f26555004ea9..69e78c4dd87a 100644
--- a/pkgs/top-level/ada-packages.nix
+++ b/pkgs/top-level/ada-packages.nix
@@ -28,6 +28,8 @@ makeScopeWithSplicing' {
 
     template-parser = self.callPackage ../development/ada-modules/template-parser { };
 
+    libspawn = self.callPackage ../development/ada-modules/libspawn { };
+
     gnatprove = self.callPackage ../development/ada-modules/gnatprove {
       ocamlPackages = pkgs.ocaml-ng.ocamlPackages_4_14;
     };
