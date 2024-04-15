From: "Jacek Galowicz" <jacek@galowicz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] NixOS integration tests: Fix setup.py formatting for latest versions of ruff and black
Date: Mon, 15 Apr 2024 10:27:04 +0000
Message-ID: <304234.patch.d469a69d5b63@nixpkgs.nixlore.dev>
In-Reply-To: <304234@nixpkgs.nixlore.dev>
References: <304234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304234/commits/d469a69d5b63e4258391fe0032220f34ef5a8c98
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/setup.py | 14 ++++++++++++++
 1 file changed, 14 insertions(+)
 create mode 100644 nixos/lib/test-driver/setup.py

diff --git a/nixos/lib/test-driver/setup.py b/nixos/lib/test-driver/setup.py
new file mode 100644
index 000000000000..85ac1472cb15
--- /dev/null
+++ b/nixos/lib/test-driver/setup.py
@@ -0,0 +1,14 @@
+from setuptools import find_packages, setup
+
+setup(
+    name="nixos-test-driver",
+    version="1.1",
+    packages=find_packages(),
+    package_data={"test_driver": ["py.typed"]},
+    entry_points={
+        "console_scripts": [
+            "nixos-test-driver=test_driver:main",
+            "generate-driver-symbols=test_driver:generate_driver_symbols",
+        ]
+    },
+)
