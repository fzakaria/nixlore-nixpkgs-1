From: "oluceps" <i@oluceps.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cgproxy: init at 0.20
Date: Mon, 11 Dec 2023 07:36:08 +0000
Message-ID: <273492.patch.9f1722ba81b0@nixpkgs.nixlore.dev>
In-Reply-To: <273492@nixpkgs.nixlore.dev>
References: <273492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273492/commits/9f1722ba81b00209e3b4438ec991cb831349cfe2
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/cg/cgproxy/package.nix | 41 +++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/cg/cgproxy/package.nix

diff --git a/pkgs/by-name/cg/cgproxy/package.nix b/pkgs/by-name/cg/cgproxy/package.nix
new file mode 100644
index 000000000000..24c8d13222c5
--- /dev/null
+++ b/pkgs/by-name/cg/cgproxy/package.nix
@@ -0,0 +1,41 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, libbpf
+, nlohmann_json
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cgproxy";
+  version = "0.20";
+
+  src = fetchFromGitHub {
+    owner = "springzfx";
+    repo = "cgproxy";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-mI57YGB0wG2ePHb8HXFth6g7QXrz8x5gGv2or0oBrEA=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    nlohmann_json
+    libbpf
+  ];
+
+  configureFlags = [
+    "-DCMAKE_INSTALL_PREFIX=$out"
+    "-DCMAKE_BUILD_TYPE=Release"
+    "-Dbuild_execsnoop_dl=ON"
+    "-Dbuild_static=OFF"
+  ];
+
+  meta = with lib; {
+    description = "Transparent Proxy with cgroup v2";
+    homepage = "https://github.com/springzfx/cgproxy";
+    license = licenses.gpl2Only;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ oluceps ];
+  };
+})
