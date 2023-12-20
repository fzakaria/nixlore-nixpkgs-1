From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] volk: init at 1.3.270
Date: Wed, 20 Dec 2023 15:40:43 +0000
Message-ID: <275668.patch.87ec5ac9cd9c@nixpkgs.nixlore.dev>
In-Reply-To: <275668@nixpkgs.nixlore.dev>
References: <275668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275668/commits/87ec5ac9cd9c58fa3626978d50c60fd276a8db04
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/volk/package.nix | 33 ++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/vo/volk/package.nix

diff --git a/pkgs/by-name/vo/volk/package.nix b/pkgs/by-name/vo/volk/package.nix
new file mode 100644
index 000000000000..ab8ba5ddbeff
--- /dev/null
+++ b/pkgs/by-name/vo/volk/package.nix
@@ -0,0 +1,33 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, vulkan-headers
+}:
+
+stdenv.mkDerivation rec {
+  pname = "volk";
+  version = "1.3.270";
+
+  src = fetchFromGitHub {
+    owner = "zeux";
+    repo = "volk";
+    rev = version;
+    hash = "sha256-qf3MygaUSN31AnlR/5o0W7cqA85Fc9aT+XemaLNfWzI=";
+  };
+
+  buildInputs = [ vulkan-headers ];
+
+  cmakeFlags = [ "-DVOLK_INSTALL=ON" ];
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = with lib; {
+    description = "Meta loader for Vulkan API";
+    homepage = "https://github.com/zeux/volk";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
+    mainProgram = "volk";
+    platforms = platforms.all;
+  };
+}
