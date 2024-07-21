From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mrc: init at 1.3.10
Date: Sun, 21 Jul 2024 07:31:40 +0000
Message-ID: <328849.patch.d2affad8b9f8@nixpkgs.nixlore.dev>
In-Reply-To: <328849@nixpkgs.nixlore.dev>
References: <328849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328849/commits/d2affad8b9f8432be2e8a4970ac4cd26e806e5eb
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mrc desc

mrc: 1.3.10 -> 1.3.13
---
 pkgs/by-name/mr/mrc/package.nix | 38 +++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/mr/mrc/package.nix

diff --git a/pkgs/by-name/mr/mrc/package.nix b/pkgs/by-name/mr/mrc/package.nix
new file mode 100644
index 000000000000..3ba8f58199b6
--- /dev/null
+++ b/pkgs/by-name/mr/mrc/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  libmcfp,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mrc";
+  version = "1.3.13";
+
+  src = fetchFromGitHub {
+    owner = "mhekkel";
+    repo = "mrc";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-ib1UpkVZ28JwSUDwU5Hy9R28z7zP/YWogoPBkQ9qRRg=";
+  };
+
+  postPatch = ''
+    sed -i 's/\(find_package([^ ]*\) [^ )]* QUIET)/\1)/g' CMakeLists.txt
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [ libmcfp ];
+
+  meta = {
+    homepage = "https://github.com/mhekkel/mrc";
+    description = "Compiler that enables embedding resources directly into executable files";
+    maintainers = with lib.maintainers; [ sigmanificient ];
+    license = lib.licenses.bsd2;
+    platforms = lib.platforms.all;
+  };
+})
