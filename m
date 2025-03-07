From: "polygon" <polygon@wh2.tu-dresden.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] toolong: Add patch required for newer textual version in nixpkgs
Date: Fri, 07 Mar 2025 20:07:16 +0000
Message-ID: <388011.patch.c2d578b41cf3@nixpkgs.nixlore.dev>
In-Reply-To: <388011@nixpkgs.nixlore.dev>
References: <388011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388011/commits/c2d578b41cf3db6d03d3e6c9255c1bf3a5a7a5b2
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/toolong/0001-log-view.patch | 41 +++++++++++++++++++++
 pkgs/by-name/to/toolong/package.nix         |  3 ++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/to/toolong/0001-log-view.patch

diff --git a/pkgs/by-name/to/toolong/0001-log-view.patch b/pkgs/by-name/to/toolong/0001-log-view.patch
new file mode 100644
index 000000000000..f6b29e579127
--- /dev/null
+++ b/pkgs/by-name/to/toolong/0001-log-view.patch
@@ -0,0 +1,41 @@
+diff --git a/src/toolong/log_view.py b/src/toolong/log_view.py
+index e8ec302..f9b58b5 100644
+--- a/src/toolong/log_view.py
++++ b/src/toolong/log_view.py
+@@ -30,7 +30,6 @@
+ from toolong.watcher import WatcherBase
+ from toolong.log_lines import LogLines
+ 
+-
+ SPLIT_REGEX = r"[\s/\[\]]"
+ 
+ MAX_DETAIL_LINE_LENGTH = 100_000
+@@ -201,10 +200,10 @@ async def mount_keys(self) -> None:
+             with self.app.batch_update():
+                 key_container = self.query_one(".key-container")
+                 await key_container.query("*").remove()
+-                bindings = [
+-                    binding
+-                    for (_, binding) in self.app.namespace_bindings.values()
+-                    if binding.show
++                bindings: list[Binding] = [
++                    binding.binding
++                    for binding in self.app.active_bindings.values()
++                    if binding.binding.show
+                 ]
+ 
+                 await key_container.mount_all(
+
+diff --git a/src/toolong/log_view.py b/src/toolong/log_view.py
+index f9b58b5..e603805 100644
+--- a/src/toolong/log_view.py
++++ b/src/toolong/log_view.py
+@@ -118,7 +118,7 @@ def render(self) -> str:
+         return f"[reverse]{self.key_display}[/reverse] {self.description}"
+ 
+     async def on_click(self) -> None:
+-        await self.app.check_bindings(self.key)
++        self.app.simulate_key(self.key)
+ 
+ 
+ class MetaLabel(Label):
diff --git a/pkgs/by-name/to/toolong/package.nix b/pkgs/by-name/to/toolong/package.nix
index 1acc17aef255..43001174c7e8 100644
--- a/pkgs/by-name/to/toolong/package.nix
+++ b/pkgs/by-name/to/toolong/package.nix
@@ -30,6 +30,9 @@ python311Packages.buildPythonApplication {
   pythonImportsCheck = [ "toolong" ];
   doCheck = false; # no tests
 
+  # From https://github.com/Textualize/toolong/pull/63, also fixes https://github.com/NixOS/nixpkgs/issues/360671
+  patches = [ ./0001-log-view.patch ];
+
   passthru.tests.version = testers.testVersion {
     package = toolong;
     command = "${lib.getExe toolong} --version";
