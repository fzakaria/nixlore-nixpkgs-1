From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python.pkgs.cwl-eval: init at 1.0.12
Date: Sat, 09 Dec 2023 09:01:54 +0000
Message-ID: <273090.patch.54db66dc2fa7@nixpkgs.nixlore.dev>
In-Reply-To: <273090@nixpkgs.nixlore.dev>
References: <273090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273090/commits/54db66dc2fa7cb03c7c6689433bf8c3e264f4900
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cwl-eval/default.nix       | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/cwl-eval/default.nix

diff --git a/pkgs/development/python-modules/cwl-eval/default.nix b/pkgs/development/python-modules/cwl-eval/default.nix
new file mode 100644
index 000000000000..6bfc7a825883
--- /dev/null
+++ b/pkgs/development/python-modules/cwl-eval/default.nix
@@ -0,0 +1,27 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, numpy
+}:
+
+buildPythonPackage rec {
+  pname = "cwl-eval";
+  version = "1.0.12";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-/55KEkHu2CBn6+dgXnz0TZI9fZ12TyIgNPyCFtDvMn0=";
+  };
+
+  propagatedBuildInputs = [
+    numpy
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/ireval/cwl";
+    mainProgram = "cwl-eval";
+    license = licenses.mit;
+    description = "C/W/L Evaluation Script";
+    maintainers = [ maintainers.gm6k ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a33be73fdec2..0c8a19abe482 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2492,6 +2492,8 @@ self: super: with self; {
 
   cwcwidth = callPackage ../development/python-modules/cwcwidth { };
 
+  cwl-eval = callPackage ../development/python-modules/cwl-eval { };
+
   cwl-upgrader = callPackage ../development/python-modules/cwl-upgrader { };
 
   cwl-utils = callPackage ../development/python-modules/cwl-utils { };
