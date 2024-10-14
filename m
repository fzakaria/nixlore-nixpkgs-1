From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nunicode: init at 1.11
Date: Mon, 14 Oct 2024 12:55:05 +0000
Message-ID: <348529.patch.22f9a591163a@nixpkgs.nixlore.dev>
In-Reply-To: <348529@nixpkgs.nixlore.dev>
References: <348529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348529/commits/22f9a591163a890fc7c73b749bd1df347a98e766
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nunicode/package.nix | 76 ++++++++++++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/nu/nunicode/package.nix

diff --git a/pkgs/by-name/nu/nunicode/package.nix b/pkgs/by-name/nu/nunicode/package.nix
new file mode 100644
index 000000000000..0025372fb2eb
--- /dev/null
+++ b/pkgs/by-name/nu/nunicode/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenv,
+  fetchFromBitbucket,
+  cmake,
+  sqlite,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nunicode";
+  version = "1.11";
+
+  outputs = [
+    "out"
+    "sqlite"
+  ];
+
+  src = fetchFromBitbucket {
+    owner = "alekseyt";
+    repo = "nunicode";
+    rev = "refs/tags/${finalAttrs.version}";
+    hash = "sha256-6255YdX7eYSAj0EAE4RgX1m4XDNIF/Nc4ZCvXzTxpag=";
+  };
+
+  postPatch = ''
+    # load correct SQLite extension on all platforms
+    substituteInPlace sqlite3/testsuite --replace-fail \
+      "NU='./libnusqlite3.so'" \
+      "NU='./libnusqlite3'"
+
+    # fix expressions using like .. escape (https://sqlite.org/lang_expr.html#like)
+    substituteInPlace sqlite3/tests.sql --replace-fail '\\' '\'
+
+    # install SQLite extension in a separate output
+    echo >>sqlite3/CMakeLists.txt \
+      'install(TARGETS nusqlite3 DESTINATION "${placeholder "sqlite"}/lib")'
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    sqlite
+  ];
+
+  # avoid name-clash on case-insensitive filesystems
+  cmakeBuildDir = "build-dir";
+
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+
+    (
+    echo running SQLite testsuite
+
+    cd sqlite3
+    RESULT=$(../../sqlite3/testsuite < ../../sqlite3/tests.sql | sqlite3)
+    grep <<<$RESULT FAILED && echo SQLite testsuite failed && false
+
+    echo SQLite testsuite succeeded
+    )
+
+    runHook postCheck
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fast, small and portable Unicode library with SQLite extension";
+    homepage = "https://bitbucket.org/alekseyt/nunicode";
+    changelog = "https://bitbucket.org/alekseyt/nunicode/src/${finalAttrs.version}/CHANGELOG";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.mjoerg ];
+    platforms = lib.platforms.unix;
+  };
+})
