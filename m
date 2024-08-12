From: "William Artero" <git@artero.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] goutline: init at 1.0.1
Date: Mon, 12 Aug 2024 23:52:46 +0000
Message-ID: <334258.patch.de6684843215@nixpkgs.nixlore.dev>
In-Reply-To: <334258@nixpkgs.nixlore.dev>
References: <334258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334258/commits/de6684843215dc10c47ae57331291ae0c70db5b8
X-GitHub-Login: wwmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goutline/package.nix | 35 ++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/go/goutline/package.nix

diff --git a/pkgs/by-name/go/goutline/package.nix b/pkgs/by-name/go/goutline/package.nix
new file mode 100644
index 000000000000..097958dd1e44
--- /dev/null
+++ b/pkgs/by-name/go/goutline/package.nix
@@ -0,0 +1,35 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  go,
+  lib,
+}:
+
+buildGoModule rec {
+  pname = "goutline";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "1pkg";
+    repo = "goutline";
+    rev = "v${version}";
+    hash = "sha256-YZM+pQobuFGlxX+t1rgiM8JMc4n1AWveQr0W3LE9yPc=";
+    postFetch = ''
+      export GOCACHE=$TMPDIR/go-build
+      export GOPATH=$TMPDIR/go
+      export GOMODCACHE=$TMPDIR/go/pkg/mod
+      cd $out
+      ${lib.getExe go} mod init github.com/1pkg/goutline
+      ${lib.getExe go} mod tidy
+    '';
+  };
+
+  vendorHash = "sha256-RNRvYpbAqKoKPnF1acIX3wbuSvu3k0tppi6ncWd6hIM=";
+
+  meta = with lib; {
+    description = "Go AST Declaration Extractor";
+    homepage = "https://github.com/1pkg/goutline";
+    license = licenses.mit;
+    maintainers = with maintainers; [ wwmoraes ];
+  };
+}
