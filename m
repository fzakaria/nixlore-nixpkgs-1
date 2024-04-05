From: "not-leader" <not-leader1@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] qpakman: init at 2024-03-07
Date: Fri, 05 Apr 2024 16:19:56 +0000
Message-ID: <301876.patch.00a24041e761@nixpkgs.nixlore.dev>
In-Reply-To: <301876@nixpkgs.nixlore.dev>
References: <301876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301876/commits/00a24041e761e1c1e0aac114d45520e4fda43c03
X-GitHub-Login: not-leader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qp/qpakman/package.nix | 38 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/qp/qpakman/package.nix

diff --git a/pkgs/by-name/qp/qpakman/package.nix b/pkgs/by-name/qp/qpakman/package.nix
new file mode 100644
index 000000000000..96d138fe0974
--- /dev/null
+++ b/pkgs/by-name/qp/qpakman/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  libpng,
+  zlib,
+}:
+stdenv.mkDerivation {
+  pname = "qpakman";
+  version = "2024-03-07";
+
+  src = fetchFromGitHub {
+    owner = "fhomolka";
+    repo = "qpakman";
+    rev = "5a76df23c11f4da619448c60a1a2ba35c316ec2b";
+    sha256 = "sha256-DzP1PTzXRn8mKnPzMpxXnN9ZvFPMWWuVedll+FjFcj4=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+  buildInputs = [
+    libpng
+    zlib
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/fhomolka/qpakman";
+    description = "A command-line tool for managing PAK and WAD files from QuakeI/II & Hexen II";
+    longDescription = '''';
+    license = licenses.gpl2Plus;
+    maintainers = [ ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f9f1dbba2960..3f5e7af3e5d1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37496,6 +37496,8 @@ with pkgs;
 
   pysolfc = python3Packages.callPackage ../games/pysolfc { };
 
+  qpakman = callPackage ../by-name/qp/qpakman/package.nix { };
+  
   qq = callPackage ../applications/networking/instant-messengers/qq { };
 
   qqwing = callPackage ../games/qqwing { };
