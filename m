From: "Saterfield990" <traysaterfield@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] torsocks: move to by-name
Date: Mon, 23 Jun 2025 12:09:26 +0000
Message-ID: <419239.patch.e80c06264b0f@nixpkgs.nixlore.dev>
In-Reply-To: <419239@nixpkgs.nixlore.dev>
References: <419239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419239/commits/e80c06264b0fa368e491d1e078995e2a71b14fbd
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/torsocks/package.nix          | 65 +++++++++++++++++++
 .../torsocks-gethostbyaddr-darwin.patch       | 33 ++++++++++
 .../tor/torsocks-gethostbyaddr-darwin.patch   | 33 ----------
 pkgs/tools/security/tor/torsocks.nix          | 65 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 98 insertions(+), 100 deletions(-)
 create mode 100644 pkgs/by-name/to/torsocks/package.nix
 create mode 100644 pkgs/by-name/to/torsocks/torsocks-gethostbyaddr-darwin.patch
 delete mode 100644 pkgs/tools/security/tor/torsocks-gethostbyaddr-darwin.patch
 delete mode 100644 pkgs/tools/security/tor/torsocks.nix

diff --git a/pkgs/by-name/to/torsocks/package.nix b/pkgs/by-name/to/torsocks/package.nix
new file mode 100644
index 000000000000..5092a1e42af9
--- /dev/null
+++ b/pkgs/by-name/to/torsocks/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  fetchpatch,
+  autoreconfHook,
+  libcap,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "torsocks";
+  version = "2.4.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.torproject.org";
+    group = "tpo";
+    owner = "core";
+    repo = "torsocks";
+    rev = "v${version}";
+    sha256 = "sha256-ocJkoF9LMLC84ukFrm5pzjp/1gaXqDz8lzr9TdG+f88=";
+  };
+
+  patches = [
+    # fix compatibility with C99
+    # https://gitlab.torproject.org/tpo/core/torsocks/-/merge_requests/9
+    (fetchpatch {
+      url = "https://gitlab.torproject.org/tpo/core/torsocks/-/commit/1171bf2fd4e7a0cab02cf5fca59090b65af9cd29.patch";
+      hash = "sha256-qu5/0fy72+02QI0cVE/6YrR1kPuJxsZfG8XeODqVOPY=";
+    })
+    # tsocks_libc_accept4 only exists on Linux, use tsocks_libc_accept on other platforms
+    (fetchpatch {
+      url = "https://gitlab.torproject.org/tpo/core/torsocks/uploads/eeec9833512850306a42a0890d283d77/0001-Fix-macros-for-accept4-2.patch";
+      hash = "sha256-XWi8+UFB8XgBFSl5QDJ+hLu/dH4CvAwYbeZz7KB10Bs=";
+    })
+    # no gethostbyaddr_r on darwin
+    ./torsocks-gethostbyaddr-darwin.patch
+  ];
+
+  postPatch =
+    ''
+      # Patch torify_app()
+      sed -i \
+        -e 's,\(local app_path\)=`which $1`,\1=`type -P $1`,' \
+        src/bin/torsocks.in
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      sed -i \
+        -e 's,\(local getcap\)=.*,\1=${libcap}/bin/getcap,' \
+        src/bin/torsocks.in
+    '';
+
+  nativeBuildInputs = [ autoreconfHook ];
+
+  doInstallCheck = true;
+  installCheckTarget = "check-recursive";
+
+  meta = {
+    description = "Wrapper to safely torify applications";
+    mainProgram = "torsocks";
+    homepage = "https://gitlab.torproject.org/tpo/core/torsocks";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ thoughtpolice ];
+  };
+}
diff --git a/pkgs/by-name/to/torsocks/torsocks-gethostbyaddr-darwin.patch b/pkgs/by-name/to/torsocks/torsocks-gethostbyaddr-darwin.patch
new file mode 100644
index 000000000000..d7d834271a94
--- /dev/null
+++ b/pkgs/by-name/to/torsocks/torsocks-gethostbyaddr-darwin.patch
@@ -0,0 +1,33 @@
+diff --git a/tests/test_dns.c b/tests/test_dns.c
+index 7e07663..acf095c 100644
+--- a/tests/test_dns.c
++++ b/tests/test_dns.c
+@@ -76,6 +76,8 @@ static void test_gethostbyname(const struct test_host *host)
+ 	return;
+ }
+ 
++#ifdef __linux__
++
+ static void test_gethostbyaddr_r_failed(void)
+ {
+ 	int result;
+@@ -129,6 +131,8 @@ static void test_gethostbyaddr_r(const struct test_host *host)
+   ok(1, "Resolved address");
+ }
+ 
++#endif
++
+ static void test_gethostbyaddr(const struct test_host *host)
+ {
+ 	struct hostent *he;
+@@ -199,8 +203,10 @@ int main(int argc, char **argv)
+ 	test_getaddrinfo(&tor_check);
+ 	test_gethostbyname(&tor_dir_auth1);
+ 	test_gethostbyaddr(&tor_dir_auth2);
++#ifdef __linux__
+ 	test_gethostbyaddr_r(&tor_dir_auth2);
+ 	test_gethostbyaddr_r_failed();
++#endif
+ 	test_getaddrinfo(&tor_localhost);
+ 
+ end:
diff --git a/pkgs/tools/security/tor/torsocks-gethostbyaddr-darwin.patch b/pkgs/tools/security/tor/torsocks-gethostbyaddr-darwin.patch
deleted file mode 100644
index d7d834271a94..000000000000
--- a/pkgs/tools/security/tor/torsocks-gethostbyaddr-darwin.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-diff --git a/tests/test_dns.c b/tests/test_dns.c
-index 7e07663..acf095c 100644
---- a/tests/test_dns.c
-+++ b/tests/test_dns.c
-@@ -76,6 +76,8 @@ static void test_gethostbyname(const struct test_host *host)
- 	return;
- }
- 
-+#ifdef __linux__
-+
- static void test_gethostbyaddr_r_failed(void)
- {
- 	int result;
-@@ -129,6 +131,8 @@ static void test_gethostbyaddr_r(const struct test_host *host)
-   ok(1, "Resolved address");
- }
- 
-+#endif
-+
- static void test_gethostbyaddr(const struct test_host *host)
- {
- 	struct hostent *he;
-@@ -199,8 +203,10 @@ int main(int argc, char **argv)
- 	test_getaddrinfo(&tor_check);
- 	test_gethostbyname(&tor_dir_auth1);
- 	test_gethostbyaddr(&tor_dir_auth2);
-+#ifdef __linux__
- 	test_gethostbyaddr_r(&tor_dir_auth2);
- 	test_gethostbyaddr_r_failed();
-+#endif
- 	test_getaddrinfo(&tor_localhost);
- 
- end:
diff --git a/pkgs/tools/security/tor/torsocks.nix b/pkgs/tools/security/tor/torsocks.nix
deleted file mode 100644
index 5092a1e42af9..000000000000
--- a/pkgs/tools/security/tor/torsocks.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  fetchpatch,
-  autoreconfHook,
-  libcap,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "torsocks";
-  version = "2.4.0";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.torproject.org";
-    group = "tpo";
-    owner = "core";
-    repo = "torsocks";
-    rev = "v${version}";
-    sha256 = "sha256-ocJkoF9LMLC84ukFrm5pzjp/1gaXqDz8lzr9TdG+f88=";
-  };
-
-  patches = [
-    # fix compatibility with C99
-    # https://gitlab.torproject.org/tpo/core/torsocks/-/merge_requests/9
-    (fetchpatch {
-      url = "https://gitlab.torproject.org/tpo/core/torsocks/-/commit/1171bf2fd4e7a0cab02cf5fca59090b65af9cd29.patch";
-      hash = "sha256-qu5/0fy72+02QI0cVE/6YrR1kPuJxsZfG8XeODqVOPY=";
-    })
-    # tsocks_libc_accept4 only exists on Linux, use tsocks_libc_accept on other platforms
-    (fetchpatch {
-      url = "https://gitlab.torproject.org/tpo/core/torsocks/uploads/eeec9833512850306a42a0890d283d77/0001-Fix-macros-for-accept4-2.patch";
-      hash = "sha256-XWi8+UFB8XgBFSl5QDJ+hLu/dH4CvAwYbeZz7KB10Bs=";
-    })
-    # no gethostbyaddr_r on darwin
-    ./torsocks-gethostbyaddr-darwin.patch
-  ];
-
-  postPatch =
-    ''
-      # Patch torify_app()
-      sed -i \
-        -e 's,\(local app_path\)=`which $1`,\1=`type -P $1`,' \
-        src/bin/torsocks.in
-    ''
-    + lib.optionalString stdenv.hostPlatform.isLinux ''
-      sed -i \
-        -e 's,\(local getcap\)=.*,\1=${libcap}/bin/getcap,' \
-        src/bin/torsocks.in
-    '';
-
-  nativeBuildInputs = [ autoreconfHook ];
-
-  doInstallCheck = true;
-  installCheckTarget = "check-recursive";
-
-  meta = {
-    description = "Wrapper to safely torify applications";
-    mainProgram = "torsocks";
-    homepage = "https://gitlab.torproject.org/tpo/core/torsocks";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ thoughtpolice ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e611c86f0fa4..e31d8a76d5c1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4490,8 +4490,6 @@ with pkgs;
 
   tor = callPackage ../tools/security/tor { };
 
-  torsocks = callPackage ../tools/security/tor/torsocks.nix { };
-
   trackma-curses = trackma.override { withCurses = true; };
 
   trackma-gtk = trackma.override { withGTK = true; };
