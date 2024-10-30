From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release-staging: init
Date: Wed, 30 Oct 2024 15:26:05 +0000
Message-ID: <352403.patch.5e4ab19f509f@nixpkgs.nixlore.dev>
In-Reply-To: <352403@nixpkgs.nixlore.dev>
References: <352403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352403/commits/5e4ab19f509f38913b62f85ed40c01f757ca11ca
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed in the Staging room on Matrix recently.

This could probably be a bit bigger than it is: perhaps building
packages like `hello`, `hello-cpp`, and `coreutils`, making sure we
exercise CMake and Meson, and possibly building Rust too. But I’ve
left it at the bare minimum for now since this seems like an obvious
Schelling point for what to build on `staging` and keeps any worries
about Hydra load or cache size growth to a minimum.

Closes: #43618
---
 pkgs/top-level/release-staging.nix | 43 ++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/top-level/release-staging.nix

diff --git a/pkgs/top-level/release-staging.nix b/pkgs/top-level/release-staging.nix
new file mode 100644
index 000000000000..3782c2c3d0c1
--- /dev/null
+++ b/pkgs/top-level/release-staging.nix
@@ -0,0 +1,43 @@
+# This file defines the builds that are run for the `staging` branch.
+#
+# This should be kept minimal to avoid unnecessary load on Hydra; the
+# point is not to duplicate `staging-next`, but to catch basic issues
+# early and make bisection less painful.
+
+{
+  nixpkgs ? {
+    outPath = (import ../../lib).cleanSource ../..;
+    revCount = 1234;
+    shortRev = "abcdef";
+    revision = "0000000000000000000000000000000000000000";
+  },
+  # The platform doubles for which we build Nixpkgs.
+  supportedSystems ? [
+    "x86_64-linux"
+    "x86_64-darwin"
+    "aarch64-linux"
+    "aarch64-darwin"
+  ],
+  # Attributes passed to nixpkgs. Don't build packages marked as unfree.
+  nixpkgsArgs ? {
+    config = {
+      allowUnfree = false;
+      inHydra = true;
+    };
+    __allowFileset = false;
+  },
+}:
+
+let
+  release-lib = import ./release-lib.nix {
+    inherit supportedSystems nixpkgsArgs;
+  };
+
+  inherit (release-lib)
+    all
+    mapTestOn
+    ;
+in
+mapTestOn {
+  stdenv = all;
+}
