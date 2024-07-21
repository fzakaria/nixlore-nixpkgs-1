From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libzeep: init at 6.0.13
Date: Sun, 21 Jul 2024 07:31:42 +0000
Message-ID: <328849.patch.243856465c71@nixpkgs.nixlore.dev>
In-Reply-To: <328849@nixpkgs.nixlore.dev>
References: <328849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328849/commits/243856465c71d8d6dff212818de4edd37f925654
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libzeep/package.nix | 39 +++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/li/libzeep/package.nix

diff --git a/pkgs/by-name/li/libzeep/package.nix b/pkgs/by-name/li/libzeep/package.nix
new file mode 100644
index 000000000000..263645a37fb6
--- /dev/null
+++ b/pkgs/by-name/li/libzeep/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  boost,
+  date,
+  mrc,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libzeep";
+  version = "6.0.13";
+
+  src = fetchFromGitHub {
+    owner = "mhekkel";
+    repo = "libzeep";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-74mYjz/jXzEU3j1kHSvTvZcIfX9csVJKTKONAZXUMvs=";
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
+    mrc
+  ];
+
+  meta = {
+    homepage = "https://mhekkel.github.io/libzeep";
+    description = "C++ library for reading and writing XML and creating web, REST and SOAP servers";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+    license = lib.licenses.boost;
+  };
+})
