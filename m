From: "t4ccer" <t4ccer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.smoke-zephyr: init at 2.0.1
Date: Wed, 27 Dec 2023 14:58:44 +0000
Message-ID: <277125.patch.1b5e7c498436@nixpkgs.nixlore.dev>
In-Reply-To: <277125@nixpkgs.nixlore.dev>
References: <277125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277125/commits/1b5e7c4984367f082491fe60a630ceb07b34b0f8
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/smoke-zephyr/default.nix   | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/smoke-zephyr/default.nix

diff --git a/pkgs/development/python-modules/smoke-zephyr/default.nix b/pkgs/development/python-modules/smoke-zephyr/default.nix
new file mode 100644
index 000000000000..f4633278c82c
--- /dev/null
+++ b/pkgs/development/python-modules/smoke-zephyr/default.nix
@@ -0,0 +1,28 @@
+{ buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, lib
+}:
+
+buildPythonPackage rec {
+  pname = "smoke-zephyr";
+  version = "2.0.1";
+
+  src = fetchFromGitHub {
+    owner = "zeroSteiner";
+    repo = "smoke-zephyr";
+    rev = "v${version}";
+    hash = "sha256-XZj8sxEWYv5z1x7LKb0T3L7MWSZbWr7lAIyjWekN+WY=";
+  };
+
+  disabled = pythonOlder "3.7";
+
+  pythonImportsCheck = [ "smoke_zephyr" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/zeroSteiner/smoke-zephyr";
+    description = "A collection of miscellaneous Python utilities";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ t4ccer ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a41f52824d61..69939f010cd8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13280,6 +13280,8 @@ self: super: with self; {
 
   smmap = callPackage ../development/python-modules/smmap { };
 
+  smoke-zephyr = callPackage ../development/python-modules/smoke-zephyr { };
+
   smpplib = callPackage ../development/python-modules/smpplib { };
 
   smpp_pdu = callPackage ../development/python-modules/smpp.pdu { };
