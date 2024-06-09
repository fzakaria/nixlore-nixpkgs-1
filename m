From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-codeql: init at 0-unstable-2024-06-09
Date: Sun, 09 Jun 2024 19:03:17 +0000
Message-ID: <318603.patch.2a01ccc5c44f@nixpkgs.nixlore.dev>
In-Reply-To: <318603@nixpkgs.nixlore.dev>
References: <318603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318603/commits/2a01ccc5c44f6ee8becc8abb262402b884aefd3e
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh-codeql/package.nix | 34 +++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/gh/gh-codeql/package.nix

diff --git a/pkgs/by-name/gh/gh-codeql/package.nix b/pkgs/by-name/gh/gh-codeql/package.nix
new file mode 100644
index 000000000000..e4b644ff09dd
--- /dev/null
+++ b/pkgs/by-name/gh/gh-codeql/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gh-codeql";
+  version = "0-unstable-2024-06-09";
+
+  src = fetchFromGitHub {
+    owner = "github";
+    repo = "gh-codeql";
+    rev = "0c422da4b003d8de22e6f98a31888d7c0b080837";
+    hash = "sha256-0hpvUyFw3oC5UT6VU3rtMKR6RCKVvhJ6inY9gjOknrE=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -m755 -D $src/gh-codeql $out/bin/gh-codeql
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "GitHub CLI extension for working with CodeQL";
+    homepage = "https://github.com/github/gh-codeql";
+    license = lib.licenses.mit;
+    mainProgram = "gh-codeql";
+    maintainers = [ lib.maintainers.luftmensch-luftmensch ];
+    platforms = lib.platforms.all;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+})
