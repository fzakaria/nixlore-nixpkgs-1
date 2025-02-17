From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] itch-dl: init at 0.5.2
Date: Mon, 17 Feb 2025 19:10:43 +0000
Message-ID: <382898.patch.646a6293b39c@nixpkgs.nixlore.dev>
In-Reply-To: <382898@nixpkgs.nixlore.dev>
References: <382898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382898/commits/646a6293b39cbc147212d732f46fe4580287d83a
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/it/itch-dl/package.nix | 49 +++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/it/itch-dl/package.nix

diff --git a/pkgs/by-name/it/itch-dl/package.nix b/pkgs/by-name/it/itch-dl/package.nix
new file mode 100644
index 000000000000..9eaf7acdeb91
--- /dev/null
+++ b/pkgs/by-name/it/itch-dl/package.nix
@@ -0,0 +1,49 @@
+{
+  fetchFromGitHub,
+  lib,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "itch-dl";
+  version = "0.5.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "DragoonAethis";
+    repo = "itch-dl";
+    tag = version;
+    hash = "sha256-MkhXM9CQXbVcnztMPnBscryXWSaSQUeoG6KtVuS8YEo=";
+  };
+
+  nativeBuildInputs = with python3Packages; [
+    pythonRelaxDepsHook
+  ];
+
+  build-system = with python3Packages; [
+    poetry-core
+  ];
+
+  dependencies = with python3Packages; [
+    beautifulsoup4
+    lxml
+    pydantic
+    requests
+    tqdm
+    urllib3
+  ];
+
+  pythonRelaxDeps = [
+    "pydantic"
+    "urllib3"
+  ];
+
+  meta = {
+    description = "Itch.io game downloader with website, game jam, collection and library support";
+    mainProgram = "itch-dl";
+    homepage = "https://github.com/DragoonAethis/itch-dl";
+    changelog = "https://github.com/DragoonAethis/itch-dl/releases/tag/${src.tag}";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ jopejoe1 ];
+  };
+}
