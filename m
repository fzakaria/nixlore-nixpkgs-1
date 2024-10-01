From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] satyrographos: init at 0.0.2.13
Date: Tue, 01 Oct 2024 06:20:53 +0000
Message-ID: <345651.patch.efe62b612a8b@nixpkgs.nixlore.dev>
In-Reply-To: <345651@nixpkgs.nixlore.dev>
References: <345651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345651/commits/efe62b612a8b99fd2015f5e2caa386eaafc97c29
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/satyrographos/package.nix | 50 +++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/sa/satyrographos/package.nix

diff --git a/pkgs/by-name/sa/satyrographos/package.nix b/pkgs/by-name/sa/satyrographos/package.nix
new file mode 100644
index 000000000000..611fdd4331e8
--- /dev/null
+++ b/pkgs/by-name/sa/satyrographos/package.nix
@@ -0,0 +1,50 @@
+{
+  ocamlPackages,
+  fetchFromGitHub,
+  lib,
+}:
+
+let
+  pname = "satyrographos";
+  version = "0.0.2.13";
+  src = fetchFromGitHub {
+    owner = "na4zagin3";
+    repo = "satyrographos";
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-f9iJTr4nV7dFCMkI8+zv9qvYWRSw8H/xbbZm2LR9cB4=";
+  };
+in
+ocamlPackages.buildDunePackage {
+  inherit pname version src;
+
+  duneVersion = "3";
+
+  nativeBuildInputs = with ocamlPackages; [
+    menhir
+  ];
+
+  buildInputs = with ocamlPackages; [
+    core_unix
+    fileutils
+    opam-format
+    opam-state
+    ppx_deriving
+    ppx_deriving_yojson
+    ppx_import
+    ppx_jane
+    shexp
+    uri
+    uri-sexp
+    yaml-sexp
+    yojson
+  ];
+
+  meta = {
+    changelog = "https://github.com/na4zagin3/satyrographos/releases/tag/${src.rev}";
+    description = "Package manager for SATySFi";
+    homepage = "https://github.com/na4zagin3/satyrographos";
+    maintainers = with lib.maintainers; [ momeemt ];
+    mainProgram = "satyrographos";
+    license = lib.licenses.lgpl3Plus;
+  };
+}
