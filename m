From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] gettextAutoreconfCompatHook: init
Date: Mon, 23 Jun 2025 16:23:31 +0000
Message-ID: <419316.patch.906eaf2b1b7c@nixpkgs.nixlore.dev>
In-Reply-To: <419316@nixpkgs.nixlore.dev>
References: <419316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419316/commits/906eaf2b1b7c3404a30455b26e4b272aee277c53
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gettextAutoreconfCompatHook/package.nix   | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ge/gettextAutoreconfCompatHook/package.nix

diff --git a/pkgs/by-name/ge/gettextAutoreconfCompatHook/package.nix b/pkgs/by-name/ge/gettextAutoreconfCompatHook/package.nix
new file mode 100644
index 000000000000..68c7c775721d
--- /dev/null
+++ b/pkgs/by-name/ge/gettextAutoreconfCompatHook/package.nix
@@ -0,0 +1,32 @@
+{
+  makeSetupHook,
+  writeText,
+  gettext,
+}:
+
+# Since gettext 0.24.1, m4 macros are installed in ${gettext}/share/gettext/m4
+# instead of ${gettext}/share/aclocal.
+# As a result, packages depending on gettext m4 macros but without
+# AM_GNU_GETTEXT_VERSION in configure.ac will fail to build during autoreconf,
+# with errors like:
+#   AC_LIB_PREPARE_PREFIX: command not found
+#   error: possibly undefined macro: AC_LIB_PREPARE_PREFIX
+#   error: possibly undefined macro: AM_ICONV
+#
+# For the intention of this breaking change, see:
+#   https://savannah.gnu.org/bugs/index.php?67090
+#
+# This hook restores the old behavior by adding ${gettext}/share/gettext/m4
+# to ACLOCAL_PATH.
+# It should only be used for packages that use autoreconf and without
+# upstream fixes for gettext 0.24.1+.
+
+makeSetupHook { name = "gettext-autoreconf-compat-hook"; } (
+  writeText "setup-hook.sh" ''
+    addGettextAclocalHook() {
+        addToSearchPath "ACLOCAL_PATH" "${gettext}/share/gettext/m4"
+    }
+
+    prependToVar preConfigurePhases addGettextAclocalHook
+  ''
+)
