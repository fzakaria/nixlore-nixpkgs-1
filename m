From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.anonymizeip: init at 1.0.0
Date: Sat, 27 Apr 2024 13:08:43 +0000
Message-ID: <307209.patch.6228d2fb035a@nixpkgs.nixlore.dev>
In-Reply-To: <307209@nixpkgs.nixlore.dev>
References: <307209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307209/commits/6228d2fb035a795ae8408b2a8350648c537d5316
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/anonymizeip/default.nix    | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/anonymizeip/default.nix

diff --git a/pkgs/development/python-modules/anonymizeip/default.nix b/pkgs/development/python-modules/anonymizeip/default.nix
new file mode 100644
index 000000000000..da906227b900
--- /dev/null
+++ b/pkgs/development/python-modules/anonymizeip/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, fetchFromGitHub
+, buildPythonPackage
+, setuptools
+, wheel
+}:
+
+buildPythonPackage rec {
+  pname = "anonymizeip";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "samuelmeuli";
+    repo = "anonymize-ip";
+    rev = "v${version}";
+    hash = "sha256-54q2R14Pdnw4FAmBufeq5NozsqC7C4W6QQPcjTSkM48=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  meta = {
+    description = "Python library for anonymizing IP addresses";
+    homepage = "https://github.com/samuelmeuli/anonymize-ip";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ soyouzpanda ];
+    mainProgram = "anonymizeip";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 21d881d64262..3ba546471929 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -547,6 +547,8 @@ self: super: with self; {
 
   amqtt = callPackage ../development/python-modules/amqtt { };
 
+  anonymizeip = callPackage ../development/python-modules/anonymizeip { };
+
   anchor-kr = callPackage ../development/python-modules/anchor-kr { };
 
   ancp-bids = callPackage ../development/python-modules/ancp-bids { };
