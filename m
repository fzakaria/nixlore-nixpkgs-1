From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] etl: init at 20.38.6
Date: Tue, 28 Nov 2023 15:38:29 +0000
Message-ID: <270670.patch.d80e69c4fc80@nixpkgs.nixlore.dev>
In-Reply-To: <270670@nixpkgs.nixlore.dev>
References: <270670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270670/commits/d80e69c4fc80b4ae85d170611d01d0d64afcc931
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/etl/package.nix | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/et/etl/package.nix

diff --git a/pkgs/by-name/et/etl/package.nix b/pkgs/by-name/et/etl/package.nix
new file mode 100644
index 000000000000..befaf0488893
--- /dev/null
+++ b/pkgs/by-name/et/etl/package.nix
@@ -0,0 +1,32 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, meson
+}:
+
+stdenv.mkDerivation rec {
+  pname = "etl";
+  version = "20.38.6";
+
+  src = fetchFromGitHub {
+    owner = "ETLCPP";
+    repo = "etl";
+    rev = version;
+    hash = "sha256-2XhtSloxjL90zKH54WjBURHKCQnSPbJOAxi3WFqIGZE=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    meson
+  ];
+
+  meta = with lib; {
+    description = "Embedded Template Library";
+    homepage = "https://github.com/ETLCPP/etl.git";
+    license = licenses.mit;
+    maintainers = with maintainers; [ matthewcroughan ];
+    platforms = platforms.all;
+  };
+}
