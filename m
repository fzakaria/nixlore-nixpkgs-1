From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] python313Packages.sanic: fix websockets 14.2 compat
Date: Thu, 13 Mar 2025 18:13:47 +0000
Message-ID: <389579.patch.07e527366622@nixpkgs.nixlore.dev>
In-Reply-To: <389579@nixpkgs.nixlore.dev>
References: <389579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389579/commits/07e5273666223add8ca5a3231bce6075be183b31
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sanic/default.nix   |  3 +++
 .../sanic/websockets-14.2-compat.patch              | 13 +++++++++++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/development/python-modules/sanic/websockets-14.2-compat.patch

diff --git a/pkgs/development/python-modules/sanic/default.nix b/pkgs/development/python-modules/sanic/default.nix
index 0a9d5f4ccc9c..e2373ad00b69 100644
--- a/pkgs/development/python-modules/sanic/default.nix
+++ b/pkgs/development/python-modules/sanic/default.nix
@@ -39,6 +39,9 @@ buildPythonPackage rec {
     hash = "sha256-17Nr0iNeZC1sHm0JETIufdMVqrhORts1WxCh8cukCKg=";
   };
 
+  # https://github.com/sanic-org/sanic/issues/3031
+  patches = [ ./websockets-14.2-compat.patch ];
+
   build-system = [ setuptools ];
 
   dependencies = [
diff --git a/pkgs/development/python-modules/sanic/websockets-14.2-compat.patch b/pkgs/development/python-modules/sanic/websockets-14.2-compat.patch
new file mode 100644
index 000000000000..9acf47757335
--- /dev/null
+++ b/pkgs/development/python-modules/sanic/websockets-14.2-compat.patch
@@ -0,0 +1,13 @@
+diff --git a/sanic/server/protocols/websocket_protocol.py b/sanic/server/protocols/websocket_protocol.py
+index beee1d26..5a3e70f2 100644
+--- a/sanic/server/protocols/websocket_protocol.py
++++ b/sanic/server/protocols/websocket_protocol.py
+@@ -147,7 +147,7 @@ class WebSocketProtocol(HttpProtocol):
+                 "".join([f"{k}: {v}\r\n" for k, v in resp.headers.items()])
+             ).encode()
+             rbody += b"\r\n"
+-            if resp.body is not None:
++            if resp.body:
+                 rbody += resp.body
+                 rbody += b"\r\n\r\n"
+             await super().send(rbody)
