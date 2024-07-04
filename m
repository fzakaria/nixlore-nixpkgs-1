From: "Anna Aurora" <anna@annaaurora.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beeref: init at 0.3.3
Date: Thu, 04 Jul 2024 14:53:26 +0000
Message-ID: <324581.patch.8f4db000fcfa@nixpkgs.nixlore.dev>
In-Reply-To: <324581@nixpkgs.nixlore.dev>
References: <324581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324581/commits/8f4db000fcfaee9e064d9fdd945f3387e7faa95f
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beeref/package.nix | 52 ++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/be/beeref/package.nix

diff --git a/pkgs/by-name/be/beeref/package.nix b/pkgs/by-name/be/beeref/package.nix
new file mode 100644
index 000000000000..96107b374e3e
--- /dev/null
+++ b/pkgs/by-name/be/beeref/package.nix
@@ -0,0 +1,52 @@
+{
+  python3Packages,
+  fetchFromGitHub,
+  lib,
+}:
+
+with python3Packages;
+buildPythonApplication rec {
+  pname = "beeref";
+  version = "0.3.3";
+
+  src = fetchFromGitHub {
+    owner = "rbreu";
+    repo = "beeref";
+    rev = "v${version}";
+    hash = "sha256-GtxiJKj3tlzI1kVXzJg0LNAUcodXSna17ZvAtsAEH4M=";
+  };
+
+  prePatch = ''
+    # Relax install dependency requirements
+    substituteInPlace setup.py \
+      --replace "pyQt6>=6.5.0,<=6.6.1" "pyQt6" \
+      --replace "pyQt6-Qt6>=6.5.0,<=6.6.1" ""
+  '';
+
+  propagatedBuildInputs = [
+    exif
+    lxml
+    pyqt6
+    rectangle-packer
+  ];
+
+  # Writeable home directory needed for tests
+  preCheck = ''
+    export HOME=$TMPDIR
+  '';
+  checkInputs = [
+    httpretty
+    pytest
+  ];
+
+  meta = with lib; {
+    description = "A reference image viewer";
+    homepage = "https://beeref.org/";
+    longDescription = ''
+      BeeRef lets you quickly arrange your reference images and view them while you create. Its minimal interface is designed not to get in the way of your creative process.
+    '';
+    license = with licenses; [ gpl3Plus ];
+    maintainers = with maintainers; [ annaaurora ];
+    mainProgram = "beeref";
+  };
+}
