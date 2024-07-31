From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] superscs: init at 1.3.2
Date: Wed, 31 Jul 2024 17:47:50 +0000
Message-ID: <331343.patch.1c48fcff9c43@nixpkgs.nixlore.dev>
In-Reply-To: <331343@nixpkgs.nixlore.dev>
References: <331343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331343/commits/1c48fcff9c43a00a965e044df8fe226a1a4f781d
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/superscs/package.nix | 44 ++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/su/superscs/package.nix

diff --git a/pkgs/by-name/su/superscs/package.nix b/pkgs/by-name/su/superscs/package.nix
new file mode 100644
index 000000000000..f558bec8a208
--- /dev/null
+++ b/pkgs/by-name/su/superscs/package.nix
@@ -0,0 +1,44 @@
+{
+  blas,
+  lapack,
+  lib,
+  fetchFromGitHub,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "superscs";
+  version = "1.3.3";
+
+  src = fetchFromGitHub {
+    owner = "kul-optec";
+    repo = "superscs";
+    #rev = "v${finalAttrs.version}";
+    # ref. https://github.com/kul-optec/superscs/pull/38
+    rev = "500070e807f92347a7c6cbdc96739521a256b71e";
+    hash = "sha256-Qu7RM6Ew4hEmoIXO0utDDVmjmNX3yt3FxWZXCQ/Xjp4=";
+  };
+
+  postPatch = lib.optionalString stdenv.isDarwin ''
+    substituteInPlace Makefile --replace-fail \
+      ".so" \
+      ".dylib"
+  '';
+
+  buildInputs = [
+    blas
+    lapack
+  ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Fast conic optimization in C";
+    homepage = "https://github.com/kul-optec/superscs";
+    changelog = "https://github.com/kul-optec/superscs/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nim65s ];
+  };
+})
