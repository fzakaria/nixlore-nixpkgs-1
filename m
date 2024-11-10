From: "Noah Snelson" <noah.snelson@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lparchive2epub: init at 1.2.4
Date: Sun, 10 Nov 2024 21:06:48 +0000
Message-ID: <355068.patch.6fa722d308a1@nixpkgs.nixlore.dev>
In-Reply-To: <355068@nixpkgs.nixlore.dev>
References: <355068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355068/commits/6fa722d308a1e9b92a1a00162f642e455c32ebb4
X-GitHub-Login: peeley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lp/lparchive2epub/package.nix | 39 ++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/lp/lparchive2epub/package.nix

diff --git a/pkgs/by-name/lp/lparchive2epub/package.nix b/pkgs/by-name/lp/lparchive2epub/package.nix
new file mode 100644
index 000000000000..e7024017bacc
--- /dev/null
+++ b/pkgs/by-name/lp/lparchive2epub/package.nix
@@ -0,0 +1,39 @@
+{
+  fetchFromGitHub,
+  lib,
+  pkgs,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "lparchive2epub";
+  version = "1.2.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Arwalk";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-z8/cIevqPKo7Eukk4WVxgSjzO1EYUYWD8orAdUKR8z8=";
+  };
+
+  build-system = with python3Packages; [ poetry-core ];
+
+  dependencies = with python3Packages; [
+    ebooklib
+    beautifulsoup4
+    tqdm
+    aiohttp
+  ];
+
+  nativeCheckInputs = [
+    python3Packages.pytestCheckHook
+  ];
+
+  meta = {
+    description = "Transform any LP from lparchive into an epub document";
+    homepage = "https://github.com/Arwalk/lparchive2epub";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nsnelson ];
+  };
+}
