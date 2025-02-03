From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] accountsservice: fix build for musl
Date: Mon, 03 Feb 2025 20:05:21 +0000
Message-ID: <379174.patch.0a73e0fdd2e9@nixpkgs.nixlore.dev>
In-Reply-To: <379174@nixpkgs.nixlore.dev>
References: <379174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379174/commits/0a73e0fdd2e93dd00dd9de4b9942c5e30e450360
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is now a transitive dependency of flatpak, which was previously
buildable for musl.
---
 .../ac/accountsservice/no-check-wtmp-path.patch      | 12 ++++++++++++
 pkgs/by-name/ac/accountsservice/package.nix          |  6 ++++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/by-name/ac/accountsservice/no-check-wtmp-path.patch

diff --git a/pkgs/by-name/ac/accountsservice/no-check-wtmp-path.patch b/pkgs/by-name/ac/accountsservice/no-check-wtmp-path.patch
new file mode 100644
index 000000000000..2c60df87db29
--- /dev/null
+++ b/pkgs/by-name/ac/accountsservice/no-check-wtmp-path.patch
@@ -0,0 +1,12 @@
+diff --git a/meson.build b/meson.build
+index 4a509e7..8bcaa97 100644
+--- a/meson.build
++++ b/meson.build
+@@ -104,7 +104,6 @@ elif cc.has_header_symbol('paths.h', '_PATH_WTMPX')
+   config_h.set('PATH_WTMP', '_PATH_WTMPX')
+ else
+   path_wtmp = '/var/log/utx.log'
+-  assert(run_command('test', '-e', path_wtmp, check: false).returncode() == 0, 'Do not know which filename to watch for wtmp changes')
+   config_h.set_quoted('PATH_WTMP', path_wtmp)
+ endif
+ 
diff --git a/pkgs/by-name/ac/accountsservice/package.nix b/pkgs/by-name/ac/accountsservice/package.nix
index 6456657b7afa..aa243383eb67 100644
--- a/pkgs/by-name/ac/accountsservice/package.nix
+++ b/pkgs/by-name/ac/accountsservice/package.nix
@@ -54,6 +54,12 @@ stdenv.mkDerivation rec {
     # Detect DM type from config file.
     # `readlink display-manager.service` won't return any of the candidates.
     ./get-dm-type-from-config.patch
+
+    # Don't assert on the existence of a path in /var/log, which will
+    # never exist inside the sandbox.
+    # Upstream is on board, but it's stalled:
+    # https://gitlab.freedesktop.org/accountsservice/accountsservice/-/merge_requests/97#note_1756635
+    ./no-check-wtmp-path.patch
   ];
 
   nativeBuildInputs =
