From: "Lampros Pitsillos" <hauahx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fuse-overlayfs: init at 1.13
Date: Thu, 16 May 2024 12:07:13 +0000
Message-ID: <312184.patch.acc81fc2216e@nixpkgs.nixlore.dev>
In-Reply-To: <312184@nixpkgs.nixlore.dev>
References: <312184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312184/commits/acc81fc2216e473800626486f934ba2a5eee41d8
X-GitHub-Login: LamprosPitsillos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/containers/fuse-overlayfs
---
 pkgs/by-name/fu/fuse-overlayfs/package.nix | 26 ++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/fu/fuse-overlayfs/package.nix

diff --git a/pkgs/by-name/fu/fuse-overlayfs/package.nix b/pkgs/by-name/fu/fuse-overlayfs/package.nix
new file mode 100644
index 000000000000..eec767ec39d8
--- /dev/null
+++ b/pkgs/by-name/fu/fuse-overlayfs/package.nix
@@ -0,0 +1,26 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+}:
+
+stdenv.mkDerivation rec {
+  pname = "fuse-overlayfs";
+  version = "1.13";
+
+  src = fetchFromGitHub {
+    owner = "containers";
+    repo = "fuse-overlayfs";
+    rev = "v${version}";
+    hash = "sha256-ngpC1KtUsIJOfpJ9dSqZn9XhKkJSpp2/6RBz/RlZ+A0=";
+  };
+
+  meta = with lib; {
+    description = "FUSE implementation for overlayfs";
+    homepage = "https://github.com/containers/fuse-overlayfs";
+    changelog = "https://github.com/containers/fuse-overlayfs/blob/${src.rev}/NEWS";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ lampros ];
+    mainProgram = "fuse-overlayfs";
+    platforms = platforms.all;
+  };
+}
