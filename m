From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] nodejs: fix tests with clangStdenv
Date: Wed, 14 Aug 2024 16:40:57 +0000
Message-ID: <334662.patch.0d0f348bb87e@nixpkgs.nixlore.dev>
In-Reply-To: <334662@nixpkgs.nixlore.dev>
References: <334662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334662/commits/0d0f348bb87e021907ab124b92f15b89efbf0120
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/default.nix             |  3 +++
 .../web/nodejs/patches/cause-segfault-optnone.patch | 13 +++++++++++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/development/web/nodejs/patches/cause-segfault-optnone.patch

diff --git a/pkgs/development/web/nodejs/default.nix b/pkgs/development/web/nodejs/default.nix
index 54aa7957139f..7422706c0443 100644
--- a/pkgs/development/web/nodejs/default.nix
+++ b/pkgs/development/web/nodejs/default.nix
@@ -433,6 +433,7 @@ in
     patches = [
       ./patches/configure-emulator-node18.patch
       ./patches/configure-armv6-vfpv2.patch
+      ./patches/cause-segfault-optnone.patch
       ./patches/disable-darwin-v8-system-instrumentation.patch
       ./patches/bypass-darwin-xcrun-node16.patch
       ./patches/revert-arm64-pointer-auth.patch
@@ -462,6 +463,7 @@ in
     patches = [
       ./patches/configure-emulator.patch
       ./patches/configure-armv6-vfpv2.patch
+      ./patches/cause-segfault-optnone.patch
       ./patches/disable-darwin-v8-system-instrumentation-node19.patch
       ./patches/bypass-darwin-xcrun-node16.patch
       ./patches/node-npm-build-npm-package-logic.patch
@@ -491,6 +493,7 @@ in
     patches = [
       ./patches/configure-emulator.patch
       ./patches/configure-armv6-vfpv2.patch
+      ./patches/cause-segfault-optnone.patch
       ./patches/disable-darwin-v8-system-instrumentation-node19.patch
       ./patches/bypass-darwin-xcrun-node16.patch
       ./patches/node-npm-build-npm-package-logic.patch
diff --git a/pkgs/development/web/nodejs/patches/cause-segfault-optnone.patch b/pkgs/development/web/nodejs/patches/cause-segfault-optnone.patch
new file mode 100644
index 000000000000..9005ba5a2fac
--- /dev/null
+++ b/pkgs/development/web/nodejs/patches/cause-segfault-optnone.patch
@@ -0,0 +1,13 @@
+Disable optimizations for CauseSegfault. At least clang over-optimizes
+this function and it does not actually segfault.
+
+--- a/src/node_process_methods.cc
++++ b/src/node_process_methods.cc
+@@ -73,6 +73,6 @@ static void Abort(const FunctionCallbackInfo<Value>& args) {
+ // For internal testing only, not exposed to userland.
+ static void CauseSegfault(const FunctionCallbackInfo<Value>& args) {
+   // This should crash hard all platforms.
+-  volatile void** d = static_cast<volatile void**>(nullptr);
++  void* volatile* d = static_cast<void* volatile*>(nullptr);
+   *d = nullptr;
+ }
