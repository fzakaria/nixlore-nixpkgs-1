From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdp-tools: patch to allow building with Emacs 30
Date: Mon, 03 Mar 2025 22:44:48 +0000
Message-ID: <386856.patch.a2689ea1a1f6@nixpkgs.nixlore.dev>
In-Reply-To: <386856@nixpkgs.nixlore.dev>
References: <386856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386856/commits/a2689ea1a1f6db90e05115a4e3fb99c42aeefd18
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 862962af8713f891f4a1aea7f78163c9bd9613c8)
---
 pkgs/tools/networking/xdp-tools/default.nix    |  7 +++++++
 pkgs/tools/networking/xdp-tools/emacs-30.patch | 13 +++++++++++++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/tools/networking/xdp-tools/emacs-30.patch

diff --git a/pkgs/tools/networking/xdp-tools/default.nix b/pkgs/tools/networking/xdp-tools/default.nix
index 500bcd6f049c..3e9dc268eecd 100644
--- a/pkgs/tools/networking/xdp-tools/default.nix
+++ b/pkgs/tools/networking/xdp-tools/default.nix
@@ -25,6 +25,13 @@ stdenv.mkDerivation rec {
     hash = "sha256-eI4sqzTaA4iRmhEY3SgySxWiCzGJ7nVebC2RVlk7OHk=";
   };
 
+  patches = [
+    # Allow building with emacs 30
+    # Submitted upstream: https://github.com/xdp-project/xdp-tools/pull/484
+    # FIXME: remove when merged
+    ./emacs-30.patch
+  ];
+
   outputs = [
     "out"
     "lib"
diff --git a/pkgs/tools/networking/xdp-tools/emacs-30.patch b/pkgs/tools/networking/xdp-tools/emacs-30.patch
new file mode 100644
index 000000000000..f95f301372a9
--- /dev/null
+++ b/pkgs/tools/networking/xdp-tools/emacs-30.patch
@@ -0,0 +1,13 @@
+diff --git a/configure b/configure
+index 271c370..33aabfa 100755
+--- a/configure
++++ b/configure
+@@ -97,7 +97,7 @@ check_toolchain()
+         EMACS=""
+     else
+         emacs_version=$($EMACS --version 2>/dev/null | head -n 1)
+-        if echo $emacs_version | grep -Eq 'GNU Emacs 2[6789]'; then
++        if echo $emacs_version | grep -Eq 'GNU Emacs (2[6789]|30)'; then
+             echo "using emacs: $emacs_version"
+         else
+             echo "not using emacs: $emacs_version"
