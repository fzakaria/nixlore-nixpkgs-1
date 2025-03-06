From: "wuyoli" <wuyoli@tilde.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] interactive-html-bom: init at v9.2.0
Date: Thu, 06 Mar 2025 15:53:23 +0000
Message-ID: <387628.patch.e88633d02a7f@nixpkgs.nixlore.dev>
In-Reply-To: <387628@nixpkgs.nixlore.dev>
References: <387628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387628/commits/e88633d02a7f00577027cb9a21e378ae3edc93b2
X-GitHub-Login: wuyoli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../in/interactive-html-bom/package.nix       | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/in/interactive-html-bom/package.nix

diff --git a/pkgs/by-name/in/interactive-html-bom/package.nix b/pkgs/by-name/in/interactive-html-bom/package.nix
new file mode 100644
index 000000000000..15bd0b246ad7
--- /dev/null
+++ b/pkgs/by-name/in/interactive-html-bom/package.nix
@@ -0,0 +1,38 @@
+{
+  fetchFromGitHub,
+  kicad-small,
+  lib,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "interactiveHtmlBom";
+  version = "2.9.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "openscopeproject";
+    repo = "InteractiveHtmlBom";
+    tag = "v${version}";
+    hash = "sha256-jUHEI0dWMFPQlXei3+0m1ruHzpG1hcRnxptNOXzXDqQ=";
+  };
+
+  build-system = [ python3Packages.hatchling ];
+
+  dependencies = [
+    python3Packages.jsonschema
+    python3Packages.wxpython
+    kicad-small
+  ];
+
+  doCheck = false;
+
+  meta = {
+    description = "Interactive HTML BOM generation for KiCad, EasyEDA, Eagle, Fusion360 and Allegro PCB designer";
+    homepage = "https://github.com/openscopeproject/InteractiveHtmlBom/";
+    license = lib.licenses.mit;
+    changelog = "https://github.com/openscopeproject/InteractiveHtmlBom/releases/tag/v${version}";
+    maintainers = with lib.maintainers; [ wuyoli ];
+    mainProgram = "generate_interactive_bom";
+  };
+}
