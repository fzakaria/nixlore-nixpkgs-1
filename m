From: "Jade Lovelace" <jadel@mercury.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemtap-sdt: init
Date: Tue, 25 Mar 2025 00:35:48 +0000
Message-ID: <392921.patch.ef09fa109256@nixpkgs.nixlore.dev>
In-Reply-To: <392921@nixpkgs.nixlore.dev>
References: <392921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392921/commits/ef09fa109256ddd1ab4ea3d5c4f8862ef067ee64
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an API-stable alias for "systemtap *just* for creating trace
points". The use case for this is that the main systemtap package has an
annoyingly large closure size of Linux version dependent stuff, which is
unnecessary for building trace points.

I am adding this after needing the same override for Lix.
---
 pkgs/by-name/gl/glib/package.nix                       |  2 +-
 pkgs/by-name/sy/systemtap-sdt/package.nix              | 10 ++++++++++
 pkgs/development/tools/profiling/systemtap/default.nix |  2 +-
 3 files changed, 12 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/sy/systemtap-sdt/package.nix

diff --git a/pkgs/by-name/gl/glib/package.nix b/pkgs/by-name/gl/glib/package.nix
index 5556e85f8566..ac71d37a45a3 100644
--- a/pkgs/by-name/gl/glib/package.nix
+++ b/pkgs/by-name/gl/glib/package.nix
@@ -65,7 +65,7 @@ let
     else
       "2.0-0.lib";
 
-  systemtap' = buildPackages.linuxPackages.systemtap.override { withStap = false; };
+  systemtap' = buildPackages.systemtap-sdt;
 
   withDtrace =
     lib.meta.availableOn stdenv.buildPlatform systemtap'
diff --git a/pkgs/by-name/sy/systemtap-sdt/package.nix b/pkgs/by-name/sy/systemtap-sdt/package.nix
new file mode 100644
index 000000000000..d2c2dad1ba06
--- /dev/null
+++ b/pkgs/by-name/sy/systemtap-sdt/package.nix
@@ -0,0 +1,10 @@
+{ linuxPackages }:
+linuxPackages.systemtap.override {
+  withStap = false;
+}
+// {
+  meta = linuxPackages.systemtap.meta // {
+    description = "Build USDT tracepoints with the 'dtrace' executable on Linux";
+    mainProgram = "dtrace";
+  };
+}
diff --git a/pkgs/development/tools/profiling/systemtap/default.nix b/pkgs/development/tools/profiling/systemtap/default.nix
index 12b7cc6d332d..7f52af9b4b34 100644
--- a/pkgs/development/tools/profiling/systemtap/default.nix
+++ b/pkgs/development/tools/profiling/systemtap/default.nix
@@ -11,7 +11,7 @@
   gnumake,
   python3,
   nixosTests,
-  withStap ? true, # avoid cyclic dependency with glib
+  withStap ? true, # avoid cyclic dependency with glib, reduce closure size substantially
 }:
 
 let
