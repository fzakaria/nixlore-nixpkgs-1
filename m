From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] alphafill: init at 2.1.0
Date: Sun, 21 Jul 2024 07:31:43 +0000
Message-ID: <328849.patch.5a930f96869a@nixpkgs.nixlore.dev>
In-Reply-To: <328849@nixpkgs.nixlore.dev>
References: <328849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328849/commits/5a930f96869a9d473beeb65938e021b85588e1d6
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alphafill/package.nix | 47 +++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/al/alphafill/package.nix

diff --git a/pkgs/by-name/al/alphafill/package.nix b/pkgs/by-name/al/alphafill/package.nix
new file mode 100644
index 000000000000..3bbccb56a4d1
--- /dev/null
+++ b/pkgs/by-name/al/alphafill/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  boost,
+  date,
+  libmcfp,
+  libcifpp,
+  libzeep,
+  mrc,
+  zlib,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "alphafill";
+  version = "2.1.0";
+
+  src = fetchFromGitHub {
+    owner = "PDB-REDO";
+    repo = "alphafill";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-vXzylvecsYDxmQ2r9W8aQsMYZqzY1mIIQLJHUCDWi9k=";
+  };
+
+  postPatch = ''
+    sed -i 's/\(find_package([^ ]*\) [^ )]* QUIET)/\1)/g' CMakeLists.txt
+  '';
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [
+    boost
+    date
+    libcifpp
+    libmcfp
+    libzeep
+    mrc
+    zlib
+  ];
+
+  meta = {
+    homepage = "https://alphafill.eu";
+    description = "Algorithm based on sequence and structure similarity that transplants missing compounds to the AlphaFold models";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+    license = lib.licenses.bsd2;
+  };
+})
