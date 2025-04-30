From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python313Packages.mitmproxy-linux: fix path to mitmproxy-linux-redirector when using mode local
Date: Wed, 30 Apr 2025 13:02:40 +0000
Message-ID: <403044.patch.f69a189f1ef8@nixpkgs.nixlore.dev>
In-Reply-To: <403044@nixpkgs.nixlore.dev>
References: <403044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403044/commits/f69a189f1ef8cbfe0d10660c90e78a7303f5fd42
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #403028
---
 .../python-modules/mitmproxy-linux/default.nix      |  5 +++++
 .../fix-mitmproxy-linux-redirector-path.diff        | 13 +++++++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/development/python-modules/mitmproxy-linux/fix-mitmproxy-linux-redirector-path.diff

diff --git a/pkgs/development/python-modules/mitmproxy-linux/default.nix b/pkgs/development/python-modules/mitmproxy-linux/default.nix
index 1b4cb3a8590c..8504fa751399 100644
--- a/pkgs/development/python-modules/mitmproxy-linux/default.nix
+++ b/pkgs/development/python-modules/mitmproxy-linux/default.nix
@@ -18,6 +18,11 @@ buildPythonPackage {
 
     substituteInPlace mitmproxy-linux-ebpf/.cargo/config.toml \
       --replace-fail 'build-std = ["core"]' ""
+
+    cp ${./fix-mitmproxy-linux-redirector-path.diff} tmp.diff
+    substituteInPlace tmp.diff \
+      --replace-fail @mitmproxy-linux-redirector@ $out/bin/mitmproxy-linux-redirector
+    patch -p1 < tmp.diff
   '';
 
   RUSTFLAGS = "-C target-feature=";
diff --git a/pkgs/development/python-modules/mitmproxy-linux/fix-mitmproxy-linux-redirector-path.diff b/pkgs/development/python-modules/mitmproxy-linux/fix-mitmproxy-linux-redirector-path.diff
new file mode 100644
index 000000000000..bd9754994355
--- /dev/null
+++ b/pkgs/development/python-modules/mitmproxy-linux/fix-mitmproxy-linux-redirector-path.diff
@@ -0,0 +1,13 @@
+diff --git a/mitmproxy-linux/mitmproxy_linux/__init__.py b/mitmproxy-linux/mitmproxy_linux/__init__.py
+index 7c50254..68aea37 100644
+--- a/mitmproxy-linux/mitmproxy_linux/__init__.py
++++ b/mitmproxy-linux/mitmproxy_linux/__init__.py
+@@ -12,6 +12,8 @@ def executable_path() -> Path:
+     for development setups this may invoke cargo to build it.
+     """
+ 
++    return "@mitmproxy-linux-redirector@"
++
+     if getattr(sys, 'frozen', False) and (pyinstaller_dir := getattr(sys, '_MEIPASS')):
+         return Path(pyinstaller_dir) / "mitmproxy-linux-redirector"
+     else:
