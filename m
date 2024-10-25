From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] charge-lnd: move to by-name
Date: Fri, 25 Oct 2024 12:13:11 +0000
Message-ID: <351155.patch.1cfdb89c6d79@nixpkgs.nixlore.dev>
In-Reply-To: <351155@nixpkgs.nixlore.dev>
References: <351155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351155/commits/1cfdb89c6d797f686c266b94686986a1c5f34e1a
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/charge-lnd/default.nix        | 40 -------------------
 pkgs/by-name/ch/charge-lnd/package.nix        | 40 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 40 insertions(+), 42 deletions(-)
 delete mode 100644 pkgs/applications/blockchains/charge-lnd/default.nix
 create mode 100644 pkgs/by-name/ch/charge-lnd/package.nix

diff --git a/pkgs/applications/blockchains/charge-lnd/default.nix b/pkgs/applications/blockchains/charge-lnd/default.nix
deleted file mode 100644
index 1ea8912a7535..000000000000
--- a/pkgs/applications/blockchains/charge-lnd/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ lib, fetchFromGitHub, python3Packages }:
-
-python3Packages.buildPythonApplication rec {
-  pname = "charge-lnd";
-  version = "0.2.13";
-
-  src = fetchFromGitHub {
-    owner = "accumulator";
-    repo = pname;
-    rev = "refs/tags/v${version}";
-    sha256 = "sha256-mNU8bhiZqvYbNUU8vJNk9WbpAVrCTi9Fy3hlIpb06ac=";
-  };
-
-  propagatedBuildInputs = with python3Packages; [
-    aiorpcx
-    colorama
-    googleapis-common-protos
-    grpcio
-    protobuf
-    six
-    termcolor
-  ];
-
-  postInstall = ''
-    install README.md -Dt $out/share/doc/charge-lnd
-  '';
-
-  doInstallCheck = true;
-  installCheckPhase = ''
-    $out/bin/charge-lnd --help > /dev/null
-  '';
-
-  meta = with lib; {
-    description = "Simple policy-based fee manager for lightning network daemon";
-    homepage = "https://github.com/accumulator/charge-lnd";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ mmilata mariaa144 ];
-    mainProgram = "charge-lnd";
-  };
-}
diff --git a/pkgs/by-name/ch/charge-lnd/package.nix b/pkgs/by-name/ch/charge-lnd/package.nix
new file mode 100644
index 000000000000..1ea8912a7535
--- /dev/null
+++ b/pkgs/by-name/ch/charge-lnd/package.nix
@@ -0,0 +1,40 @@
+{ lib, fetchFromGitHub, python3Packages }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "charge-lnd";
+  version = "0.2.13";
+
+  src = fetchFromGitHub {
+    owner = "accumulator";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-mNU8bhiZqvYbNUU8vJNk9WbpAVrCTi9Fy3hlIpb06ac=";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    aiorpcx
+    colorama
+    googleapis-common-protos
+    grpcio
+    protobuf
+    six
+    termcolor
+  ];
+
+  postInstall = ''
+    install README.md -Dt $out/share/doc/charge-lnd
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    $out/bin/charge-lnd --help > /dev/null
+  '';
+
+  meta = with lib; {
+    description = "Simple policy-based fee manager for lightning network daemon";
+    homepage = "https://github.com/accumulator/charge-lnd";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ mmilata mariaa144 ];
+    mainProgram = "charge-lnd";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bb1ca051f067..debce077bea6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33907,8 +33907,6 @@ with pkgs;
 
   btcpayserver-altcoins = callPackage ../applications/blockchains/btcpayserver { altcoinSupport = true; };
 
-  charge-lnd = callPackage ../applications/blockchains/charge-lnd { };
-
   cryptop = python3.pkgs.callPackage ../applications/blockchains/cryptop { };
 
   dcrctl = callPackage ../applications/blockchains/dcrctl { };
