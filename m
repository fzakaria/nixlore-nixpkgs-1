From: "fliiiix" <hi@l33t.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] crow: init at 1.2
Date: Sat, 12 Oct 2024 16:28:56 +0000
Message-ID: <348112.patch.5d2a2c808968@nixpkgs.nixlore.dev>
In-Reply-To: <348112@nixpkgs.nixlore.dev>
References: <348112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348112/commits/5d2a2c808968382abbc8cb2b1b2a84def570ef70
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crow/package.nix | 41 ++++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/cr/crow/package.nix

diff --git a/pkgs/by-name/cr/crow/package.nix b/pkgs/by-name/cr/crow/package.nix
new file mode 100644
index 000000000000..357a98600cd9
--- /dev/null
+++ b/pkgs/by-name/cr/crow/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  asio,
+  python3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "crow";
+  version = "1.2";
+
+  src = fetchFromGitHub {
+    owner = "crowcpp";
+    repo = "crow";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-fokj+KiS6frPVOoOvETxW3ue95kCcYhdhOlN3efzBd4=";
+  };
+
+  propagatedBuildInputs = [ asio ];
+  nativeBuildInputs = [
+    asio
+    cmake
+    python3
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "CROW_BUILD_EXAMPLES" false)
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "A Fast and Easy to use microframework for the web";
+    homepage = "https://crowcpp.org/";
+    maintainers = with lib.maintainers; [ l33tname ];
+    platforms = lib.platforms.all;
+    license = lib.licenses.bsd3;
+  };
+})
