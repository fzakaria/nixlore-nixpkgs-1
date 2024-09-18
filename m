From: "Matias Zwinger" <matias.zwinger@csc.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcsa: init at 1.26-unstable-2024-03-22
Date: Wed, 18 Sep 2024 19:11:36 +0000
Message-ID: <342864.patch.ad449e1864b1@nixpkgs.nixlore.dev>
In-Reply-To: <342864@nixpkgs.nixlore.dev>
References: <342864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342864/commits/ad449e1864b1235e1f611f0a8860813bc61ed830
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 75c4c3d421afa448e647a889eb9dc2377c5827f6)
---
 pkgs/by-name/li/libcsa/package.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/li/libcsa/package.nix

diff --git a/pkgs/by-name/li/libcsa/package.nix b/pkgs/by-name/li/libcsa/package.nix
new file mode 100644
index 000000000000..5308a71d962d
--- /dev/null
+++ b/pkgs/by-name/li/libcsa/package.nix
@@ -0,0 +1,30 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  unstableGitUpdater,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  name = "csa";
+  version = "1.26-unstable-2024-03-22";
+
+  src = fetchFromGitHub {
+    owner = "sakov";
+    repo = "csa-c";
+    rev = "7b48134613d1d3b337af6d5762df9999a703fb1a";
+    hash = "sha256-G/VhXpdvXBT9I6pwiQXVqCoXhc29wJQpGyLeM3kgv7I=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/csa";
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = with lib; {
+    description = "C code for cubic spline approximation of 2D scattered data";
+    homepage = "https://github.com/sakov/csa-c/";
+    platforms = platforms.unix;
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ mkez ];
+    mainProgram = "csabathy";
+  };
+})
