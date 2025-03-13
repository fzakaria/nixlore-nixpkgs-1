From: "dagadtwok" <41807270+dagadtwok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pyroveil: init at 2.0.0
Date: Thu, 13 Mar 2025 20:55:08 +0000
Message-ID: <389645.patch.701ccbd73213@nixpkgs.nixlore.dev>
In-Reply-To: <389645@nixpkgs.nixlore.dev>
References: <389645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389645/commits/701ccbd73213798f1f66dc00b7f9b857b39b02e6
X-GitHub-Login: dagadtwok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/games/pyroveil/default.nix | 50 +++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/tools/games/pyroveil/default.nix

diff --git a/pkgs/tools/games/pyroveil/default.nix b/pkgs/tools/games/pyroveil/default.nix
new file mode 100644
index 000000000000..83369cbd248b
--- /dev/null
+++ b/pkgs/tools/games/pyroveil/default.nix
@@ -0,0 +1,50 @@
+{ 
+    stdenv,
+    cmake,
+    lib,
+    ninja,
+    gcc,
+    git,
+    python311,
+    fetchFromGitHub
+}:
+
+stdenv.mkDerivation {
+  pname = "Pyroveil";
+  # I don't see a version specification anywhere, only in json files.
+  version = "2.0.0";
+  src = (fetchFromGitHub {
+    owner = "HansKristian-Work";
+    repo = "pyroveil";
+    rev = "7fde4d6d0ebc664f33ebc6a42d8c2975bf353bfe";
+    sha256 = "sha256-sKvqcmQsbK8YuCdN2+5NKmyE0Sc8iA45IpYnFRItqiU=";
+    fetchSubmodules = true;
+  }).overrideAttrs (oldAttrs: {
+    env = oldAttrs.env or { } // {
+      GIT_CONFIG_COUNT = 1;
+      GIT_CONFIG_KEY_0 = "url.https://github.com/.insteadOf";
+      GIT_CONFIG_VALUE_0 = "git@github.com:";
+    };
+  });
+
+  nativeBuildInputs = [ 
+    cmake 
+    ninja 
+    gcc 
+    git 
+    python311  
+  ];
+  
+  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ];
+
+  postPatch = ''
+    substituteInPlace layer/CMakeLists.txt \
+    --replace "\''${CMAKE_INSTALL_PREFIX}/\''${CMAKE_INSTALL_LIBDIR}" "\''${CMAKE_INSTALL_FULL_LIBDIR}"
+  '';
+
+  meta = {
+    description =
+      "Vulkan layer to replace shaders or roundtrip them to workaround driver bugs";
+    license = lib.licenses.mit;
+  };
+}
