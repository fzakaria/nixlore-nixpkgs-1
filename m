From: "Fea" <feathecutie@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ivm: init at 0.5.0
Date: Sat, 06 Jul 2024 18:20:32 +0000
Message-ID: <325089.patch.bd3215c582ff@nixpkgs.nixlore.dev>
In-Reply-To: <325089@nixpkgs.nixlore.dev>
References: <325089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325089/commits/bd3215c582ff2632eab834302e5dcac210564055
X-GitHub-Login: feathecutie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/iv/ivm/package.nix | 54 +++++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/iv/ivm/package.nix

diff --git a/pkgs/by-name/iv/ivm/package.nix b/pkgs/by-name/iv/ivm/package.nix
new file mode 100644
index 000000000000..705bbf14a041
--- /dev/null
+++ b/pkgs/by-name/iv/ivm/package.nix
@@ -0,0 +1,54 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, makeWrapper
+, cargo
+, llvm_16
+, stdenv
+, libffi
+, libz
+, libxml2
+, ncurses
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "ivm";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "inko-lang";
+    repo = "ivm";
+    rev = "v${version}";
+    hash = "sha256-z0oo1JUZbX3iT8N9+14NcqUzalpARImcbtUiQYS4djA=";
+  };
+
+  cargoHash = "sha256-EP3fS4lAGOaXJXAM22ZCn4+9Ah8TM1+wvNerKCKByo0=";
+
+  buildInputs = [
+    stdenv.cc.cc.lib
+  ];
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  postFixup = ''
+    wrapProgram $out/bin/ivm \
+      --prefix PATH : ${lib.makeBinPath [ cargo llvm_16.dev stdenv.cc ]} \
+      --prefix LIBRARY_PATH : ${lib.makeLibraryPath [
+        libffi
+        libz
+        libxml2
+        ncurses
+      ]}
+  '';
+
+  meta = {
+    description = "Cross-platform Inko version manager";
+    homepage = "https://github.com/inko-lang/ivm";
+    license = lib.licenses.mpl20;
+    maintainers = [ lib.maintainers.feathecutie ];
+    platforms = lib.platforms.unix;
+    mainProgram = "ivm";
+  };
+}
