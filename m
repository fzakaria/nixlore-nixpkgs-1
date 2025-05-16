From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python3Packages.aiobtclientrpc: init at 5.0.1
Date: Fri, 16 May 2025 01:49:39 +0000
Message-ID: <407500.patch.5a816783f146@nixpkgs.nixlore.dev>
In-Reply-To: <407500@nixpkgs.nixlore.dev>
References: <407500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407500/commits/5a816783f146ebf6682f5b65bcd8c162382ed787
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiobtclientrpc/default.nix | 75 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 77 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiobtclientrpc/default.nix

diff --git a/pkgs/development/python-modules/aiobtclientrpc/default.nix b/pkgs/development/python-modules/aiobtclientrpc/default.nix
new file mode 100644
index 000000000000..cdc4e76c5315
--- /dev/null
+++ b/pkgs/development/python-modules/aiobtclientrpc/default.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitea,
+  async-timeout,
+  httpx,
+  httpx-socks,
+  proxy-py,
+  pytest-asyncio,
+  pytest-mock,
+  pytestCheckHook,
+  python-socks,
+  rencode,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "aiobtclientrpc";
+  version = "5.0.1";
+  pyproject = true;
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "plotski";
+    repo = "aiobtclientrpc";
+    tag = "v${version}";
+    hash = "sha256-2nBrIMlYUI4PwirkiSJSkw5zw2Kc/KoVRyIIYYx4iYs=";
+  };
+
+  pythonRelaxDeps = [
+    "async-timeout"
+  ];
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    async-timeout
+    httpx
+    httpx-socks
+    python-socks
+    rencode
+  ] ++ python-socks.optional-dependencies.asyncio;
+
+  nativeCheckInputs = [
+    proxy-py
+    pytest-asyncio
+    pytest-mock
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # Missing lambda parameter
+    "test_add_event_handler_with_autoremove"
+    # Try to use `htpasswd` and `nginx` with hard-coded paths
+    "test_authentication_error[rtorrent_http]"
+    "test_api_as_context_manager[rtorrent_http]"
+    "test_add_and_remove_torrents[rtorrent_http-paused]"
+    "test_add_and_remove_torrents[rtorrent_http-started]"
+    "test_proxy[rtorrent_http-http_proxy]"
+    "test_timeout[rtorrent_http]"
+    "test_event_subscriptions_survive_reconnecting[rtorrent_http]"
+    "test_waiting_for_event[rtorrent_http]"
+  ];
+
+  pythonImportsCheck = [ "aiobtclientrpc" ];
+
+  meta = {
+    description = "Asynchronous low-level communication with BitTorrent clients";
+    homepage = "https://aiobtclientrpc.readthedocs.io";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ambroisie ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c1b3e50d9c39..f1bdf2f50466 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -221,6 +221,8 @@ self: super: with self; {
 
   aiobroadlink = callPackage ../development/python-modules/aiobroadlink { };
 
+  aiobtclientrpc = callPackage ../development/python-modules/aiobtclientrpc { };
+
   aiocache = callPackage ../development/python-modules/aiocache { };
 
   aiocoap = callPackage ../development/python-modules/aiocoap { };
