From: "Robert Richter" <robert.richter@rrcomtech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zulip-emoji-mapping: init at 1.0.1
Date: Wed, 28 Aug 2024 15:18:26 +0000
Message-ID: <337953.patch.032ac734392b@nixpkgs.nixlore.dev>
In-Reply-To: <337953@nixpkgs.nixlore.dev>
References: <337953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337953/commits/032ac734392b2bc42ec1d985cf8c10f2c0ba7b63
X-GitHub-Login: judgeNotFound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../zulip-emoji-mapping/default.nix           | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/zulip-emoji-mapping/default.nix

diff --git a/pkgs/development/python-modules/zulip-emoji-mapping/default.nix b/pkgs/development/python-modules/zulip-emoji-mapping/default.nix
new file mode 100644
index 000000000000..74c6919b2e9b
--- /dev/null
+++ b/pkgs/development/python-modules/zulip-emoji-mapping/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonPackage rec {
+  pname = "zulip-emoji-mapping";
+  version = "1.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "GearKite";
+    repo = "zulip-emoji-mapping";
+    rev = "v${version}";
+    hash = "sha256-logm5uAnLAcFqI7mUxKEO9ZmHqRkd6CFiCW4B5tqZzg=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  pythonImportsCheck = [
+    "zulip_emoji_mapping"
+  ];
+
+  meta = {
+    description = "Get emojis by Zulip names";
+    homepage = "https://github.com/GearKite/zulip-emoji-mapping";
+    changelog = "https://github.com/GearKite/zulip-emoji-mapping/releases";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ robertrichter ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0995390b2ff8..28ed08c9c7ea 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18065,6 +18065,8 @@ self: super: with self; {
 
   zulip = callPackage ../development/python-modules/zulip { };
 
+  zulip-emoji-mapping = callPackage ../development/python-modules/zulip-emoji-mapping { };
+
   zwave-me-ws = callPackage ../development/python-modules/zwave-me-ws { };
 
   zwave-js-server-python = callPackage ../development/python-modules/zwave-js-server-python { };
