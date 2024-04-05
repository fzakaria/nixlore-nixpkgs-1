From: "Stefan Hertrampf" <stefan.hertrampf@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] nixos/test-driver: add junit-xml python package
Date: Fri, 05 Apr 2024 08:57:51 +0000
Message-ID: <301772.patch.c2c525f5bcf4@nixpkgs.nixlore.dev>
In-Reply-To: <301772@nixpkgs.nixlore.dev>
References: <301772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301772/commits/c2c525f5bcf44918f43b00f8424c30b56f1ac73b
X-GitHub-Login: hertrste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/default.nix    | 1 +
 nixos/lib/test-driver/pyproject.toml | 4 ++++
 2 files changed, 5 insertions(+)

diff --git a/nixos/lib/test-driver/default.nix b/nixos/lib/test-driver/default.nix
index 1acdaacc4e65..7e1d0ad70d7d 100644
--- a/nixos/lib/test-driver/default.nix
+++ b/nixos/lib/test-driver/default.nix
@@ -24,6 +24,7 @@ python3Packages.buildPythonApplication {
     coreutils
     netpbm
     python3Packages.colorama
+    python3Packages.junit-xml
     python3Packages.ptpython
     qemu_pkg
     socat
diff --git a/nixos/lib/test-driver/pyproject.toml b/nixos/lib/test-driver/pyproject.toml
index 17b7130a4bad..9d9ff7c0a97b 100644
--- a/nixos/lib/test-driver/pyproject.toml
+++ b/nixos/lib/test-driver/pyproject.toml
@@ -31,6 +31,10 @@ ignore_missing_imports = true
 module = "ptpython.*"
 ignore_missing_imports = true
 
+[[tool.mypy.overrides]]
+module = "junit_xml.*"
+ignore_missing_imports = true
+
 [tool.black]
 line-length = 88
 target-version = ['py39']
