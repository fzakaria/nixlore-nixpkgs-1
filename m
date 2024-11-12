From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] litestar: init at 2.12.1
Date: Tue, 12 Nov 2024 12:47:23 +0000
Message-ID: <355414.patch.c9fa166a596e@nixpkgs.nixlore.dev>
In-Reply-To: <355414@nixpkgs.nixlore.dev>
References: <355414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355414/commits/c9fa166a596e736e6542bde81eb9a1b7aefabda6
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/litestar/package.nix | 55 ++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/li/litestar/package.nix

diff --git a/pkgs/by-name/li/litestar/package.nix b/pkgs/by-name/li/litestar/package.nix
new file mode 100644
index 000000000000..66c9dc2ccdd6
--- /dev/null
+++ b/pkgs/by-name/li/litestar/package.nix
@@ -0,0 +1,55 @@
+{
+  python3Packages,
+  lib,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "litestar";
+  version = "2.12.1";
+  pyproject = true;
+
+  build-system = with python3Packages; [
+    hatchling
+  ];
+
+  src = fetchFromGitHub {
+    owner = "litestar-org";
+    repo = "litestar";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-bWo+hhSij0H9XGxpqg1/h7O8U8jjTmlaIHfCU5I4RSI=";
+  };
+
+  dependencies = with python3Packages; [
+    anyio
+    click
+    redis
+    httpx
+    msgspec
+    multidict
+    jinja2
+    pyyaml
+    rich
+    rich-click
+    typing-extensions
+    psutil
+    polyfactory
+    trio
+    cryptography
+    psycopg
+    fsspec
+    mako
+    time-machine
+    asyncpg
+    picologging
+  ];
+
+  meta = {
+    homepage = "https://litestar.dev/";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ bot-wxt1221 ];
+    changelog = "https://github.com/litestar-org/litestar/releases/tag/v${version}";
+    description = "Production-ready, Light, Flexible and Extensible ASGI API framework";
+    license = lib.licenses.mit;
+  };
+}
