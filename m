From: "Justin Wood" <me@ankhers.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slipshow: init at 0.2.0
Date: Thu, 20 Feb 2025 16:51:01 +0000
Message-ID: <383700.patch.0770b90e78c2@nixpkgs.nixlore.dev>
In-Reply-To: <383700@nixpkgs.nixlore.dev>
References: <383700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383700/commits/0770b90e78c209916186f27ff79c7f3ecfd10286
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slipshow/package.nix | 44 ++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/sl/slipshow/package.nix

diff --git a/pkgs/by-name/sl/slipshow/package.nix b/pkgs/by-name/sl/slipshow/package.nix
new file mode 100644
index 000000000000..d3a85d38dafb
--- /dev/null
+++ b/pkgs/by-name/sl/slipshow/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  ocamlPackages,
+  fetchFromGitHub,
+}:
+
+ocamlPackages.buildDunePackage rec {
+  pname = "slipshow";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "panglesd";
+    repo = "slipshow";
+    tag = "v${version}";
+    hash = "sha256-1gjQDkjDxanshvn1fNxwpJFt12uRWnkmRbs0tWdTgtM=";
+  };
+
+  buildInputs = [
+    ocamlPackages.cmdliner
+    ocamlPackages.base64
+    ocamlPackages.bos
+    ocamlPackages.lwt
+    ocamlPackages.irmin-watcher
+    ocamlPackages.js_of_ocaml-compiler
+    ocamlPackages.js_of_ocaml-lwt
+    ocamlPackages.magic-mime
+    ocamlPackages.dream
+    ocamlPackages.fpath
+    ocamlPackages.brr
+    ocamlPackages.ppx_blob
+    ocamlPackages.sexplib
+    ocamlPackages.ppx_sexp_conv
+  ];
+
+  nativeBuildInputs = [ ocamlPackages.js_of_ocaml ];
+
+  meta = {
+    homepage = "https://github.com/panglesd/slipshow/";
+    description = "Engine for displaying slips, the next-gen version of slides";
+    license = lib.licenses.gpl3;
+    maintainers = [ lib.maintainers.ankhers ];
+    platforms = lib.platforms.linux;
+  };
+}
