From: "nek0" <nek0@nek0.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lager: init at 0.1.0
Date: Sun, 15 Oct 2023 02:09:12 +0000
Message-ID: <261138.patch.8dd11c5f1933@nixpkgs.nixlore.dev>
In-Reply-To: <261138@nixpkgs.nixlore.dev>
References: <261138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261138/commits/8dd11c5f193394159d88e52fbadab6d8930c8a4f
X-GitHub-Login: nek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lager/package.nix | 34 +++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/la/lager/package.nix

diff --git a/pkgs/by-name/la/lager/package.nix b/pkgs/by-name/la/lager/package.nix
new file mode 100644
index 000000000000..29a67119c14f
--- /dev/null
+++ b/pkgs/by-name/la/lager/package.nix
@@ -0,0 +1,34 @@
+{ callPackage, stdenv, lib
+, fetchFromGitHub
+, boost, immer, zug
+, pkg-config, cmake
+}:
+
+stdenv.mkDerivation rec {
+  pname = "lager";
+  version = "0.1.0";
+  src = fetchFromGitHub {
+    owner = "arximboldi";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-KTHrVV/186l4klwlcfDwFsKVoOVqWCUPzHnIbWuatbg=";
+  };
+  buildInputs = [
+    boost
+    immer
+    zug
+  ];
+  nativeBuildInputs = [
+    cmake
+  ];
+  cmakeFlags = [
+    "-Dlager_BUILD_TESTS=OFF"
+    "-Dlager_BUILD_EXAMPLES=OFF"
+  ];
+  meta = with lib; {
+    homepage    = "https://github.com/arximboldi/lager";
+    description = "library for functional interactive c++ programs";
+    license     = licenses.lgpl3Plus;
+    maintainers = with maintainers; [ nek0 ];
+  };
+}
