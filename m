From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] octotail: init at 1.0.17
Date: Wed, 25 Jun 2025 15:33:04 +0000
Message-ID: <419929.patch.429d01150f4f@nixpkgs.nixlore.dev>
In-Reply-To: <419929@nixpkgs.nixlore.dev>
References: <419929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419929/commits/429d01150f4f1767d21e852b9dabb236fdf6813a
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/oc/octotail/package.nix | 50 ++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/oc/octotail/package.nix

diff --git a/pkgs/by-name/oc/octotail/package.nix b/pkgs/by-name/oc/octotail/package.nix
new file mode 100644
index 000000000000..8e4327fd5279
--- /dev/null
+++ b/pkgs/by-name/oc/octotail/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "octotail";
+  version = "1.0.17";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "getbettr";
+    repo = "octotail";
+    tag = "v${version}";
+    hash = "sha256-UC+3XLls8WL4yquCYc8QsPTrKrO5gO8v2NUTM3dMy18=";
+  };
+
+  build-system = [
+    python3.pkgs.hatchling
+  ];
+
+  dependencies = with python3.pkgs; [
+    fake-useragent
+    mitmproxy
+    pygithub
+    pykka
+    pyppeteer
+    pyppeteer-stealth
+    pyxdg
+    returns
+    rich
+    shellingham
+    termcolor
+    typer
+    websockets
+  ];
+
+  pythonImportsCheck = [
+    "octotail"
+  ];
+
+  meta = {
+    description = "Live tail GitHub Action runs on 'git push'. It's cursed";
+    homepage = "https://github.com/getbettr/octotail";
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ phanirithvij ];
+    mainProgram = "octotail";
+  };
+}
