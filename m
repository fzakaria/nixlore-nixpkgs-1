From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zulip-emoji-mapping: init at 1.0.1
Date: Fri, 02 Feb 2024 06:52:28 +0000
Message-ID: <285705.patch.28ac26ebf6a5@nixpkgs.nixlore.dev>
In-Reply-To: <285705@nixpkgs.nixlore.dev>
References: <285705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285705/commits/28ac26ebf6a548f1392c23e4712faf306600e80d
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 .../zulip-emoji-mapping/default.nix           | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/zulip-emoji-mapping/default.nix

diff --git a/pkgs/development/python-modules/zulip-emoji-mapping/default.nix b/pkgs/development/python-modules/zulip-emoji-mapping/default.nix
new file mode 100644
index 000000000000..77367868b8d5
--- /dev/null
+++ b/pkgs/development/python-modules/zulip-emoji-mapping/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, poetry-core
+, setuptools
+, wheel
+}:
+
+buildPythonPackage rec {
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
+  nativeBuildInputs = [
+    poetry-core
+    setuptools
+    wheel
+  ];
+
+  pythonImportsCheck = [ "zulip_emoji_mapping" ];
+
+  meta = with lib; {
+    description = "";
+    homepage = "https://github.com/GearKite/zulip-emoji-mapping";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ raitobezarius ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bbe47854459b..f8b22df6417a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16656,6 +16656,8 @@ self: super: with self; {
 
   zulip = callPackage ../development/python-modules/zulip { };
 
+  zulip-emoji-mapping = callPackage ../development/python-modules/zulip-emoji-mapping { };
+
   zwave-me-ws = callPackage ../development/python-modules/zwave-me-ws { };
 
   zwave-js-server-python = callPackage ../development/python-modules/zwave-js-server-python { };
