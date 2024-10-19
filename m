From: "fliiiix" <hi@l33t.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kangaru: init at 4.3.2
Date: Sat, 19 Oct 2024 13:01:33 +0000
Message-ID: <349770.patch.7642cf2bdcb5@nixpkgs.nixlore.dev>
In-Reply-To: <349770@nixpkgs.nixlore.dev>
References: <349770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349770/commits/7642cf2bdcb5d7e14ec9bcf939a81c1490b76e96
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kangaru/package.nix | 32 +++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ka/kangaru/package.nix

diff --git a/pkgs/by-name/ka/kangaru/package.nix b/pkgs/by-name/ka/kangaru/package.nix
new file mode 100644
index 000000000000..372b2da899ba
--- /dev/null
+++ b/pkgs/by-name/ka/kangaru/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kangaru";
+  version = "4.3.2";
+
+  src = fetchFromGitHub {
+    owner = "gracicot";
+    repo = "kangaru";
+    rev = "refs/tags/v${finalAttrs.version}";
+    sha256 = "sha256-30gmNo68cDGmGjS75KySyORC6s1NBI925QuZyOv3Kag=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Inversion of control container for C++11, C++14 and later";
+    homepage = "https://github.com/gracicot/kangaru";
+    maintainers = with lib.maintainers; [ l33tname ];
+    platforms = lib.platforms.all;
+    license = lib.licenses.mit;
+  };
+})
