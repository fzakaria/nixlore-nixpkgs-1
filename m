From: "GenericNerdyUsername" <genericnerdyusername@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codexctl: init at 1701639955
Date: Wed, 13 Dec 2023 15:14:17 +0000
Message-ID: <273996.patch.b0d3adea4f51@nixpkgs.nixlore.dev>
In-Reply-To: <273996@nixpkgs.nixlore.dev>
References: <273996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273996/commits/b0d3adea4f518d0dd4c31f95a3a2b2b7ac6b5201
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/remarkable/codexctl/default.nix      | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/applications/misc/remarkable/codexctl/default.nix

diff --git a/pkgs/applications/misc/remarkable/codexctl/default.nix b/pkgs/applications/misc/remarkable/codexctl/default.nix
new file mode 100644
index 000000000000..0c48d43c78de
--- /dev/null
+++ b/pkgs/applications/misc/remarkable/codexctl/default.nix
@@ -0,0 +1,37 @@
+{ lib, buildPythonApplication, fetchFromGitHub, python3Packages }:
+
+buildPythonApplication rec {
+  pname = "codexctl";
+  version = "1701639955";
+  format = "other";
+
+  src = fetchFromGitHub {
+    owner = "jayy001";
+    repo = pname;
+    rev = version;
+    hash = "sha256-7+4gNISI2TBcoyX+2Xj9Ch4NopAnFNNUh2zhp8jiBYQ=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/codexctl
+    cp codexctl.py $out/share/codexctl
+    cp -r modules/ $out/share/codexctl
+
+    makeWrapper ${python3Packages.python.interpreter} $out/bin/codexctl \
+      --set PYTHONPATH "$PYTHONPATH" \
+      --add-flags "-O $out/share/codexctl/codexctl.py"
+
+    runHook postInstall
+  '';
+
+  propagatedBuildInputs = with python3Packages; [ paramiko psutil requests loguru protobuf six ];
+
+  meta = with lib; {
+    description = "A tool to modify remarkable device versions";
+    homepage = "https://github.com/jayy001/codexctl";
+    license = licenses.gpl3;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4f89a1d73db6..b9108673d537 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6359,6 +6359,8 @@ with pkgs;
 
   remarkable-mouse = python3Packages.callPackage ../applications/misc/remarkable/remarkable-mouse { };
 
+  codexctl = python3Packages.callPackage ../applications/misc/remarkable/codexctl { };
+
   restream = callPackage ../applications/misc/remarkable/restream { };
 
   ropgadget = with python3Packages; toPythonApplication ropgadget;
