From: "rczb" <rc-zb@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] newlisp: init at 10.7.5
Date: Sat, 13 Jul 2024 09:13:31 +0000
Message-ID: <326778.patch.3c406f13b521@nixpkgs.nixlore.dev>
In-Reply-To: <326778@nixpkgs.nixlore.dev>
References: <326778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326778/commits/3c406f13b5219c6ecb7c177176101e0780e8005e
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/newlisp/package.nix | 47 +++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/ne/newlisp/package.nix

diff --git a/pkgs/by-name/ne/newlisp/package.nix b/pkgs/by-name/ne/newlisp/package.nix
new file mode 100644
index 000000000000..c38df75a3e25
--- /dev/null
+++ b/pkgs/by-name/ne/newlisp/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  fetchurl,
+  stdenv,
+  libffi,
+  readline,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "newlisp";
+  version = "10.7.5";
+
+  src = fetchurl {
+    url = "https://www.newlisp.org/downloads/newlisp-${finalAttrs.version}.tgz";
+    hash = "sha256-3C0P9lHCsnW8SvOvi6WYUab7bh6t3CCudftgsekBJuw=";
+  };
+
+  buildInputs = [
+    libffi
+    readline
+  ];
+
+  configureScript = "./configure-alt";
+
+  doCheck = true;
+  checkTarget = "testall";
+
+  meta = {
+    description = "Lisp-like, general-purpose scripting language";
+    longDescription = ''
+      newLISP is a Lisp-like, general-purpose scripting language. It is
+      especially well-suited for applications in AI, simulation, natural
+      language processing, big data, machine learning and statistics. Because
+      of its small resource requirements, newLISP is excellent for embedded
+      systems applications. Most of the functions you will ever need are
+      already built in. This includes networking functions, support for
+      distributed and multicore processing, and Bayesian statistics.
+    '';
+    homepage = "https://www.newlisp.org/";
+    downloadPage = "https://www.newlisp.org/downloads/";
+    changelog = "https://www.newlisp.org/downloads/newlisp-${finalAttrs.version}/doc/CHANGES";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ rc-zb ];
+    mainProgram = "newlisp";
+    platforms = lib.platforms.linux;
+  };
+})
