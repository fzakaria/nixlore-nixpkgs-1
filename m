From: "tahanonu" <tochipreciousahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] readline: init at 8.3
Date: Sun, 21 Jul 2024 00:53:03 +0000
Message-ID: <328790.patch.007aa1f3af0e@nixpkgs.nixlore.dev>
In-Reply-To: <328790@nixpkgs.nixlore.dev>
References: <328790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328790/commits/007aa1f3af0edf52b4d5964a528cacb14d159d4e
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: http://git.savannah.gnu.org/cgit/readline.git/tag/?h=readline-8.3-alpha
---
 pkgs/by-name/re/readline/package.nix | 41 ++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/re/readline/package.nix

diff --git a/pkgs/by-name/re/readline/package.nix b/pkgs/by-name/re/readline/package.nix
new file mode 100644
index 000000000000..7f7735163513
--- /dev/null
+++ b/pkgs/by-name/re/readline/package.nix
@@ -0,0 +1,41 @@
+{
+  fetchgit,
+  lib,
+  ncurses,
+  stdenv,
+  termcap,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "readline";
+  version = "readline-8.3-alpha";
+
+  src = fetchgit {
+    name = "readline";
+    url = "https://git.savannah.gnu.org/git/${pname}.git";
+    rev = "${version}";
+    hash = "sha256-kSP/8hEirW7k8lvfQtkXkTFk46bmxZAFwRwM1xwdcx8=";
+  };
+
+  buildInputs = [
+    ncurses
+    termcap
+  ];
+
+  confgureFlags = [
+    "--with-curses"
+    "--with-shared-termcap-library"
+    "--enable-bracketed-paste-default"
+    "--enable-install-examples"
+    "--enable-multibyte"
+    "--enable-shared"
+    "--enable-static"
+  ];
+
+  meta = {
+    description = "Python bindings for the PCRE2 library created by Philip Hazel";
+    homepage = "https://github.com/grtetrault/pcre2.py";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ tochiaha ];
+  };
+}
