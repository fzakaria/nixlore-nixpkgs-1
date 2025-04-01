From: "Jade Lovelace" <jadel@mercury.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] [backport release-24.11] systemtap-sdt: init
Date: Tue, 01 Apr 2025 15:00:34 +0000
Message-ID: <395203.patch.3bb25f86c15f@nixpkgs.nixlore.dev>
In-Reply-To: <395203@nixpkgs.nixlore.dev>
References: <395203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395203/commits/3bb25f86c15f96c6a37789a6ecb16925d58bb853
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an API-stable alias for "systemtap *just* for creating trace
points". The use case for this is that the main systemtap package has an
annoyingly large closure size of Linux version dependent stuff, which is
unnecessary for building trace points.

I am adding this after needing the same override for Lix.

(cherry picked from commit ef09fa109256ddd1ab4ea3d5c4f8862ef067ee64)
See: https://github.com/NixOS/nixpkgs/pull/392921
---
 pkgs/by-name/sy/systemtap-sdt/package.nix              | 10 ++++++++++
 pkgs/development/libraries/glib/default.nix            |  2 +-
 pkgs/development/tools/profiling/systemtap/default.nix |  2 +-
 3 files changed, 12 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/sy/systemtap-sdt/package.nix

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
diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
index d12b1be1b5b4..5ce1a3d08611 100644
--- a/pkgs/development/libraries/glib/default.nix
+++ b/pkgs/development/libraries/glib/default.nix
@@ -46,7 +46,7 @@ let
                   else if (stdenv.hostPlatform.extensions.library == ".dll") then "2.0-0.dll"
                   else "2.0-0.lib";
 
-  systemtap' = buildPackages.linuxPackages.systemtap.override { withStap = false; };
+  systemtap' = buildPackages.systemtap-sdt;
   withDtrace =
     lib.meta.availableOn stdenv.buildPlatform systemtap' &&
     # dtrace support requires sys/sdt.h header
diff --git a/pkgs/development/tools/profiling/systemtap/default.nix b/pkgs/development/tools/profiling/systemtap/default.nix
index 955cec56124f..83463e184253 100644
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
