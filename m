From: "Vaci" <vaci@vaci.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] quill-cpp: init at 3.8.0
Date: Thu, 25 Apr 2024 19:04:33 +0000
Message-ID: <306840.patch.6891e9b03486@nixpkgs.nixlore.dev>
In-Reply-To: <306840@nixpkgs.nixlore.dev>
References: <306840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306840/commits/6891e9b0348673a160242e821f5f5feeb413aef0
X-GitHub-Login: vaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quill-cpp/package.nix | 33 +++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/qu/quill-cpp/package.nix

diff --git a/pkgs/by-name/qu/quill-cpp/package.nix b/pkgs/by-name/qu/quill-cpp/package.nix
new file mode 100644
index 000000000000..0ddce677dfcd
--- /dev/null
+++ b/pkgs/by-name/qu/quill-cpp/package.nix
@@ -0,0 +1,33 @@
+{
+  cmake,
+  fetchFromGitHub,
+  lib,
+  stdenv
+}:
+
+stdenv.mkDerivation rec {
+  pname = "quill-cpp";
+  version = "3.8.0";
+
+  src = fetchFromGitHub {
+    owner = "odygrd";
+    repo = "quill";
+    rev = "v${version}";
+    sha256 = "sha256-8AS/1Yb8sHO/0wpjNZk/b18QtDM2tR7+DFnClFeMMPI=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  meta = with lib; {
+    description = "A high-performance, cross-platform logging library";
+    homepage = "https://github.com/odygrd/quill";
+    license = licenses.mit;
+    maintainers = [ maintainers.vaci ];
+    sourceProvenance = [
+      sourceTypes.fromSource
+    ];
+  };
+}
+
