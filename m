From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.rigour: init at 0.8.2
Date: Thu, 02 Jan 2025 01:59:02 +0000
Message-ID: <370095.patch.70c17c87ed19@nixpkgs.nixlore.dev>
In-Reply-To: <370095@nixpkgs.nixlore.dev>
References: <370095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370095/commits/70c17c87ed19b7f8d23da74b0a5404e23f13f516
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rigour/default.nix         | 67 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/development/python-modules/rigour/default.nix

diff --git a/pkgs/development/python-modules/rigour/default.nix b/pkgs/development/python-modules/rigour/default.nix
new file mode 100644
index 000000000000..0d11ffb20d47
--- /dev/null
+++ b/pkgs/development/python-modules/rigour/default.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  babel,
+  banal,
+  fingerprints,
+  jellyfish,
+  jinja2,
+  normality,
+  python-stdnum,
+  pytz,
+  pyyaml,
+  rapidfuzz,
+  typing-extensions,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "rigour";
+  version = "0.8.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "opensanctions";
+    repo = "rigour";
+    tag = "v${version}";
+    hash = "sha256-endggriOj+DBWfcYDQ034OvzxVCaHV9QUMAk0qtSYPg=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    babel
+    banal
+    fingerprints
+    jellyfish
+    jinja2
+    normality
+    python-stdnum
+    pytz
+    pyyaml
+    rapidfuzz
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [
+    "rigour"
+    "rigour.names"
+    "rigour.ids"
+    "rigour.langs"
+    "rigour.mime"
+    "rigour.addresses"
+  ];
+
+  meta = {
+    description = "Data cleaning and validation functions for names, languages, identifiers, etc";
+    homepage = "https://opensanctions.github.io/rigour";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e8e028f38ac1..235c165a28c1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14126,6 +14126,8 @@ self: super: with self; {
 
   riden = callPackage ../development/python-modules/riden { };
 
+  rigour = callPackage ../development/python-modules/rigour { };
+
   ring-doorbell = callPackage ../development/python-modules/ring-doorbell { };
 
   rio-tiler = callPackage ../development/python-modules/rio-tiler { };
