From: "Niklas Halonen" <niklas.halonen@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pixiefairy: init at 0.2.5
Date: Thu, 15 May 2025 19:48:22 +0000
Message-ID: <407446.patch.15ad3c6d11e6@nixpkgs.nixlore.dev>
In-Reply-To: <407446@nixpkgs.nixlore.dev>
References: <407446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407446/commits/15ad3c6d11e6aa7b41a14342728d7db6a2adbe5f
X-GitHub-Login: xhalo32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixiefairy/package.nix | 46 ++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/pi/pixiefairy/package.nix

diff --git a/pkgs/by-name/pi/pixiefairy/package.nix b/pkgs/by-name/pi/pixiefairy/package.nix
new file mode 100644
index 000000000000..82dceff64461
--- /dev/null
+++ b/pkgs/by-name/pi/pixiefairy/package.nix
@@ -0,0 +1,46 @@
+{
+  python3Packages,
+  fetchFromGitHub,
+  lib,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "pixiefairy";
+  version = "0.2.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "xhalo32";
+    repo = "pixiefairy";
+    tag = "v${version}";
+    hash = "sha256-mqzdehvIUVJKatkMtD9Hmv6U4tRpyK84rDzM3yRvgZc=";
+  };
+
+  build-system = [ python3Packages.poetry-core ];
+  dependencies = with python3Packages; [
+    pyyaml
+    click
+    colorama
+    fastapi
+    gevent
+    loguru
+    pydantic-yaml
+    shellingham
+    typer
+    urllib3
+    uvicorn
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Pixiecore API server companion";
+    homepage = "https://github.com/xhalo32/pixiefairy";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      niklashh
+    ];
+    mainProgram = "pixiefairy";
+  };
+}
