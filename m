From: "lelgenio" <lelgenio@lelgenio.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kak-tree-sitter: init at 1.1.2
Date: Sun, 11 Aug 2024 17:07:11 +0000
Message-ID: <333951.patch.e81bb18a0f23@nixpkgs.nixlore.dev>
In-Reply-To: <333951@nixpkgs.nixlore.dev>
References: <333951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333951/commits/e81bb18a0f23dc88f08ccd58d526be969934a01c
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ka/kak-tree-sitter-unwrapped/package.nix  | 35 +++++++++++++++++++
 pkgs/by-name/ka/kak-tree-sitter/package.nix   | 27 ++++++++++++++
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/ka/kak-tree-sitter-unwrapped/package.nix
 create mode 100644 pkgs/by-name/ka/kak-tree-sitter/package.nix

diff --git a/pkgs/by-name/ka/kak-tree-sitter-unwrapped/package.nix b/pkgs/by-name/ka/kak-tree-sitter-unwrapped/package.nix
new file mode 100644
index 000000000000..49c04df4dd03
--- /dev/null
+++ b/pkgs/by-name/ka/kak-tree-sitter-unwrapped/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromSourcehut,
+  nix-update-script,
+  testers,
+  kak-tree-sitter-unwrapped,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "kak-tree-sitter-unwrapped";
+  version = "1.1.2";
+
+  src = fetchFromSourcehut {
+    owner = "~hadronized";
+    repo = "kak-tree-sitter";
+    rev = "kak-tree-sitter-v${version}";
+    hash = "sha256-wBWfSyR8LGtug/mCD0bJ4lbdN3trIA/03AnCxZoEOSA=";
+  };
+
+  cargoHash = "sha256-v0DNcWPoHdquOlyPoPLoFulz66yCPR1W1Z3uuTjli5k=";
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion { package = kak-tree-sitter-unwrapped; };
+  };
+
+  meta = {
+    homepage = "https://git.sr.ht/~hadronized/kak-tree-sitter";
+    description = "Server that interfaces tree-sitter with kakoune";
+    mainProgram = "kak-tree-sitter";
+    license = with lib.licenses; [ bsd3 ];
+    maintainers = with lib.maintainers; [ lelgenio ];
+  };
+}
diff --git a/pkgs/by-name/ka/kak-tree-sitter/package.nix b/pkgs/by-name/ka/kak-tree-sitter/package.nix
new file mode 100644
index 000000000000..e80edb2f369e
--- /dev/null
+++ b/pkgs/by-name/ka/kak-tree-sitter/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  makeWrapper,
+  symlinkJoin,
+  tinycc,
+  kak-tree-sitter-unwrapped,
+}:
+
+symlinkJoin rec {
+  pname = lib.replaceStrings [ "-unwrapped" ] [ "" ] kak-tree-sitter-unwrapped.pname;
+  inherit (kak-tree-sitter-unwrapped) version;
+  name = "${pname}-${version}";
+
+  paths = [ kak-tree-sitter-unwrapped ];
+  nativeBuildInputs = [ makeWrapper ];
+
+  # Tree-Sitter grammars are C programs that need to be compiled
+  # Use tinycc as cc to reduce closure size
+  postBuild = ''
+    mkdir -p $out/libexec/tinycc/bin
+    ln -s ${lib.getExe tinycc} $out/libexec/tinycc/bin/cc
+    wrapProgram "$out/bin/ktsctl" \
+      --suffix PATH : $out/libexec/tinycc/bin
+  '';
+
+  inherit (kak-tree-sitter-unwrapped) meta;
+}
