From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] taler-{sync,challenger}: rename from {sync,challenger}
Date: Thu, 29 Aug 2024 13:25:39 +0000
Message-ID: <338184.patch.78dadb20715a@nixpkgs.nixlore.dev>
In-Reply-To: <338184@nixpkgs.nixlore.dev>
References: <338184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338184/commits/78dadb20715a890b3f515af0ba50e15104eeccf0
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/challenger/package.nix       | 81 --------------------
 pkgs/by-name/sy/sync/package.nix             | 63 ---------------
 pkgs/by-name/ta/taler-challenger/package.nix | 81 ++++++++++++++++++++
 pkgs/by-name/ta/taler-sync/package.nix       | 63 +++++++++++++++
 4 files changed, 144 insertions(+), 144 deletions(-)
 delete mode 100644 pkgs/by-name/ch/challenger/package.nix
 delete mode 100644 pkgs/by-name/sy/sync/package.nix
 create mode 100644 pkgs/by-name/ta/taler-challenger/package.nix
 create mode 100644 pkgs/by-name/ta/taler-sync/package.nix

diff --git a/pkgs/by-name/ch/challenger/package.nix b/pkgs/by-name/ch/challenger/package.nix
deleted file mode 100644
index 807305595fcd..000000000000
--- a/pkgs/by-name/ch/challenger/package.nix
+++ /dev/null
@@ -1,81 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchgit,
-  autoreconfHook,
-  libgcrypt,
-  pkg-config,
-  texinfo,
-  curl,
-  gnunet,
-  jansson,
-  libgnurl,
-  libmicrohttpd,
-  libsodium,
-  libtool,
-  postgresql,
-  taler-exchange,
-  taler-merchant,
-  runtimeShell,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "challenger";
-  version = "0.13.0";
-
-  src = fetchgit {
-    url = "https://git.taler.net/challenger.git";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-OlUgE40Qo7on9VaMGKJ/MRWActDBqPe7Ja95dv1OFhA=";
-  };
-
-  # https://git.taler.net/challenger.git/tree/bootstrap
-  preAutoreconf = ''
-    # Generate Makefile.am in contrib/
-    pushd contrib
-    rm -f Makefile.am
-    find wallet-core/challenger/ -type f -printf '  %p \\\n' | sort > Makefile.am.ext
-    # Remove extra '\' at the end of the file
-    truncate -s -2 Makefile.am.ext
-    cat Makefile.am.in Makefile.am.ext >> Makefile.am
-    # Prevent accidental editing of the generated Makefile.am
-    chmod -w Makefile.am
-    popd
-  '';
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    autoreconfHook
-    libgcrypt
-    pkg-config
-    texinfo
-  ];
-
-  buildInputs = [
-    curl
-    gnunet
-    jansson
-    libgcrypt
-    libgnurl
-    libmicrohttpd
-    libsodium
-    libtool
-    postgresql
-    taler-exchange
-    taler-merchant
-  ];
-
-  preFixup = ''
-    substituteInPlace $out/bin/challenger-{dbconfig,send-post.sh} \
-      --replace-fail "/bin/bash" "${runtimeShell}"
-  '';
-
-  meta = {
-    description = "OAuth 2.0-based authentication service that validates user can receive messages at a certain address";
-    homepage = "https://git.taler.net/challenger.git";
-    license = lib.licenses.agpl3Plus;
-    maintainers = with lib.maintainers; [ wegank ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/sy/sync/package.nix b/pkgs/by-name/sy/sync/package.nix
deleted file mode 100644
index 2ec154929907..000000000000
--- a/pkgs/by-name/sy/sync/package.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchgit,
-  autoreconfHook,
-  libgcrypt,
-  pkg-config,
-  curlWithGnuTls,
-  gnunet,
-  jansson,
-  libmicrohttpd,
-  libsodium,
-  libtool,
-  postgresql,
-  taler-exchange,
-  taler-merchant,
-  runtimeShell,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "sync";
-  version = "0.13.1";
-
-  src = fetchgit {
-    url = "https://git.taler.net/sync.git";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-v5OQVpyTDWYGJrEbnOIDYu0nZlJcMN5AGunfn6G7s20=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    autoreconfHook
-    libgcrypt
-    pkg-config
-  ];
-
-  buildInputs = [
-    curlWithGnuTls
-    gnunet
-    jansson
-    libgcrypt
-    libmicrohttpd
-    libsodium
-    libtool
-    postgresql
-    taler-exchange
-    taler-merchant
-  ];
-
-  preFixup = ''
-    substituteInPlace "$out/bin/sync-dbconfig" \
-      --replace-fail "/bin/bash" "${runtimeShell}"
-  '';
-
-  meta = {
-    description = "Backup and synchronization service";
-    homepage = "https://git.taler.net/sync.git";
-    license = lib.licenses.agpl3Plus;
-    maintainers = with lib.maintainers; [ wegank ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/ta/taler-challenger/package.nix b/pkgs/by-name/ta/taler-challenger/package.nix
new file mode 100644
index 000000000000..0a3404e94f58
--- /dev/null
+++ b/pkgs/by-name/ta/taler-challenger/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  autoreconfHook,
+  libgcrypt,
+  pkg-config,
+  texinfo,
+  curl,
+  gnunet,
+  jansson,
+  libgnurl,
+  libmicrohttpd,
+  libsodium,
+  libtool,
+  postgresql,
+  taler-exchange,
+  taler-merchant,
+  runtimeShell,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "taler-challenger";
+  version = "0.13.0";
+
+  src = fetchgit {
+    url = "https://git.taler.net/challenger.git";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-OlUgE40Qo7on9VaMGKJ/MRWActDBqPe7Ja95dv1OFhA=";
+  };
+
+  # https://git.taler.net/challenger.git/tree/bootstrap
+  preAutoreconf = ''
+    # Generate Makefile.am in contrib/
+    pushd contrib
+    rm -f Makefile.am
+    find wallet-core/challenger/ -type f -printf '  %p \\\n' | sort > Makefile.am.ext
+    # Remove extra '\' at the end of the file
+    truncate -s -2 Makefile.am.ext
+    cat Makefile.am.in Makefile.am.ext >> Makefile.am
+    # Prevent accidental editing of the generated Makefile.am
+    chmod -w Makefile.am
+    popd
+  '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    libgcrypt
+    pkg-config
+    texinfo
+  ];
+
+  buildInputs = [
+    curl
+    gnunet
+    jansson
+    libgcrypt
+    libgnurl
+    libmicrohttpd
+    libsodium
+    libtool
+    postgresql
+    taler-exchange
+    taler-merchant
+  ];
+
+  preFixup = ''
+    substituteInPlace $out/bin/challenger-{dbconfig,send-post.sh} \
+      --replace-fail "/bin/bash" "${runtimeShell}"
+  '';
+
+  meta = {
+    description = "OAuth 2.0-based authentication service that validates user can receive messages at a certain address";
+    homepage = "https://git.taler.net/challenger.git";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ wegank ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/ta/taler-sync/package.nix b/pkgs/by-name/ta/taler-sync/package.nix
new file mode 100644
index 000000000000..08f872abe803
--- /dev/null
+++ b/pkgs/by-name/ta/taler-sync/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  autoreconfHook,
+  libgcrypt,
+  pkg-config,
+  curlWithGnuTls,
+  gnunet,
+  jansson,
+  libmicrohttpd,
+  libsodium,
+  libtool,
+  postgresql,
+  taler-exchange,
+  taler-merchant,
+  runtimeShell,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "taler-sync";
+  version = "0.13.1";
+
+  src = fetchgit {
+    url = "https://git.taler.net/sync.git";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-v5OQVpyTDWYGJrEbnOIDYu0nZlJcMN5AGunfn6G7s20=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    libgcrypt
+    pkg-config
+  ];
+
+  buildInputs = [
+    curlWithGnuTls
+    gnunet
+    jansson
+    libgcrypt
+    libmicrohttpd
+    libsodium
+    libtool
+    postgresql
+    taler-exchange
+    taler-merchant
+  ];
+
+  preFixup = ''
+    substituteInPlace "$out/bin/sync-dbconfig" \
+      --replace-fail "/bin/bash" "${runtimeShell}"
+  '';
+
+  meta = {
+    description = "Backup and synchronization service";
+    homepage = "https://git.taler.net/sync.git";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ wegank ];
+    platforms = lib.platforms.linux;
+  };
+})
