From: "Katherine Jamison" <axertheaxe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] desk-exec: init at 1.0.2
Date: Fri, 15 Nov 2024 20:57:08 +0000
Message-ID: <356280.patch.14201d3a9d46@nixpkgs.nixlore.dev>
In-Reply-To: <356280@nixpkgs.nixlore.dev>
References: <356280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356280/commits/14201d3a9d46f2b4362fe5ad3b08053830c25fd7
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/desk-exec/package.nix | 40 +++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/de/desk-exec/package.nix

diff --git a/pkgs/by-name/de/desk-exec/package.nix b/pkgs/by-name/de/desk-exec/package.nix
new file mode 100644
index 000000000000..61dfad8939b6
--- /dev/null
+++ b/pkgs/by-name/de/desk-exec/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  installShellFiles,
+  stdenv,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "desk-exec";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "AxerTheAxe";
+    repo = "desk-exec";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-bJLdd07IAf+ba++vtS0iSmeQSGygwSVNry2bHTDAgjE=";
+  };
+
+  cargoHash = "sha256-pK1WDtGkpPZgFwEm59TqoH7EkKPQivNuvsiOG0dbum4=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    pushd target/${stdenv.hostPlatform.config}/release/dist
+      installShellCompletion desk-exec.{bash,fish}
+      installShellCompletion _desk-exec
+      installManPage desk-exec.1
+    popd
+  '';
+
+  meta = {
+    description = "Execute programs defined in XDG desktop entries directly from the command line";
+    homepage = "https://github.com/AxerTheAxe/desk-exec";
+    license = lib.licenses.unlicense;
+    maintainers = [ lib.maintainers.axertheaxe ];
+    mainProgram = "desk-exec";
+    platforms = lib.platforms.linux;
+  };
+}
