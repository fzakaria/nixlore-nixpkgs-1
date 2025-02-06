From: "Adam Perkowski" <adas1per@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] julec: init at 0.1.2
Date: Thu, 06 Feb 2025 19:06:02 +0000
Message-ID: <379891.patch.19da07f91fbc@nixpkgs.nixlore.dev>
In-Reply-To: <379891@nixpkgs.nixlore.dev>
References: <379891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379891/commits/19da07f91fbc20f04c065045f553e9352a32354a
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sebaguardian <sebaguardian13@gmail.com>
Signed-off-by: Adam Perkowski <adas1per@protonmail.com>
---
 pkgs/by-name/ju/julec/package.nix | 89 +++++++++++++++++++++++++++++++
 1 file changed, 89 insertions(+)
 create mode 100644 pkgs/by-name/ju/julec/package.nix

diff --git a/pkgs/by-name/ju/julec/package.nix b/pkgs/by-name/ju/julec/package.nix
new file mode 100644
index 000000000000..6e0ecd4e5004
--- /dev/null
+++ b/pkgs/by-name/ju/julec/package.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  clang,
+}:
+
+let
+  irFile =
+    if stdenv.hostPlatform.system == "x86_64-linux" then
+      "linux-amd64.cpp"
+    else if stdenv.hostPlatform.system == "aarch64-linux" then
+      "linux-arm64.cpp"
+    else if stdenv.hostPlatform.system == "i686-linux" then
+      "linux-i386.cpp"
+    else if stdenv.hostPlatform.system == "x86_64-darwin" then
+      "darwin-amd64.cpp"
+    else if stdenv.hostPlatform.system == "aarch64-darwin" then
+      "darwin-arm64.cpp"
+    else
+      abort "Unsupported platform: ${stdenv.hostPlatform.system}";
+in
+stdenv.mkDerivation rec {
+  pname = "julec";
+  version = "0.1.2";
+  irCommit = "03f3ebe18a79bb8dcb5440f0e6297e1d2e032e19";
+
+  src = fetchFromGitHub {
+    owner = "julelang";
+    repo = "jule";
+    rev = "jule${version}";
+    name = "jule-${version}";
+    sha256 = "FhM25fff0TAhnO1RX0rhqHyox7ksyqYFBKSFby/4i0E=";
+  };
+
+  irSrc = fetchFromGitHub {
+    owner = "julelang";
+    repo = "julec-ir";
+    rev = irCommit;
+    name = "jule-ir-${version}";
+    sha256 = "0omZu/2t09eOqbLAps3KdGy6InrtzeIoM3rLtkmJwqE=";
+  };
+
+  dontConfigure = true;
+  propagatedBuildInputs = [ clang ];
+
+  unpackPhase = ''
+    cp -R ${src}/* .
+    cp "${irSrc}/src/${irFile}" ./ir.cpp
+    mkdir -p bin
+
+    chmod +w -R .
+
+    find ./*/* -type f -name '*.md' -exec rm -f {} +
+  '';
+
+  buildPhase = ''
+    echo "Building ${pname} v${version} for ${stdenv.hostPlatform.system}..."
+    clang++ ./ir.cpp \
+      --std=c++17 \
+      -O0 \
+      -Wno-everything \
+      -o "bin/${pname}"
+  '';
+
+  installPhase = ''
+    mkdir -p $out/lib/jule
+    mkdir -p $out/bin
+    cp -R api $out/lib/jule/api
+    cp -R std $out/lib/jule/std
+    cp -R bin $out/lib/jule/bin
+    ln -s $out/lib/jule/bin/${pname} $out/bin/${pname}
+  '';
+
+  meta = with lib; {
+    description = "The Jule Programming Language Compiler";
+    longDescription = ''
+      Jule is an effective programming language designed to build efficient, fast, reliable and safe software while maintaining simplicity.
+      It is a statically typed, compiled language with a syntax influenced by Go, Rust, and C++.
+    '';
+    homepage = "https://jule.dev";
+    license = licenses.bsd3;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [
+      adamperkowski
+      sebaguardian
+    ];
+  };
+}
