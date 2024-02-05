From: "genevieve-me" <genevieve-me@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: eventlet
Date: Mon, 05 Feb 2024 00:23:33 +0000
Message-ID: <272430.c1926010765@nixpkgs.nixlore.dev>
In-Reply-To: <272430@nixpkgs.nixlore.dev>
References: <272430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272430#issuecomment-1926010765
X-GitHub-Login: genevieve-me
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be pretty easy to apply the patch for now, but it might be better to wait for eventlet 0.35.2 (which should presumably release soon?) and update the package? I'm not sure if any other packages in nixpkgs will break when moving from 0.33. If anyone is running into this, you just need:
```diff
From c127b02b60a8a374d36e98f98e452b37cf59b864 Mon Sep 17 00:00:00 2001
From: Genevieve <me@genevievemendoza.com>
Date: Sun, 4 Feb 2024 19:21:03 -0500
Subject: [PATCH 1/1] patch eventlet for kernel 6.6

---
 .../python-modules/eventlet/default.nix            |  3 +++
 .../python-modules/eventlet/greenio-test.patch     | 14 ++++++++++++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/development/python-modules/eventlet/greenio-test.patch

diff --git a/pkgs/development/python-modules/eventlet/default.nix b/pkgs/development/python-modules/eventlet/default.nix
index 07f19e3493d9..64a7b95ac5dd 100644
--- a/pkgs/development/python-modules/eventlet/default.nix
+++ b/pkgs/development/python-modules/eventlet/default.nix
@@ -34,6 +34,9 @@ buildPythonPackage rec {
   };
 
   patches = [
+    # shrink TCP buffer window before connecting, so test passes on kernel>=6.6
+    # from https://github.com/eventlet/eventlet/pull/905
+    ./greenio-test.patch    
     # Python 3.12 fixes:
     # - remove usage of distutils
     # - replace ssl.wrap_socket usage
diff --git a/pkgs/development/python-modules/eventlet/greenio-test.patch b/pkgs/development/python-modules/eventlet/greenio-test.patch
new file mode 100644
index 000000000000..b6f78b5bc813
--- /dev/null
+++ b/pkgs/development/python-modules/eventlet/greenio-test.patch
@@ -0,0 +1,14 @@
+diff --git a/tests/greenio_test.py b/tests/greenio_test.py
+index ce87cf5..b4bce02 100644
+--- a/tests/greenio_test.py
++++ b/tests/greenio_test.py
+@@ -417,8 +417,8 @@ class TestGreenSocket(tests.LimitedTestCase):
+ 
+         server_evt = eventlet.spawn(server)
+         client = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
+-        client.connect(('127.0.0.1', listener.getsockname()[1]))
+         bufsized(client)
++        client.connect(('127.0.0.1', listener.getsockname()[1]))
+         large_evt = eventlet.spawn(read_large, client)
+         eventlet.sleep(0)
+         client.sendall(b'hello world')
-- 
2.43.0

```
