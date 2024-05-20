From: "Ivan Kovnatsky" <75213+ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python311Packages.elevenlabs: init at 1.2.2
Date: Mon, 20 May 2024 09:22:44 +0000
Message-ID: <313087.patch.5838df8e5cd1@nixpkgs.nixlore.dev>
In-Reply-To: <313087@nixpkgs.nixlore.dev>
References: <313087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313087/commits/5838df8e5cd19f00c9af887938c1abddc7af42f5
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/elevenlabs/default.nix     | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/elevenlabs/default.nix

diff --git a/pkgs/development/python-modules/elevenlabs/default.nix b/pkgs/development/python-modules/elevenlabs/default.nix
new file mode 100644
index 000000000000..92348f934a88
--- /dev/null
+++ b/pkgs/development/python-modules/elevenlabs/default.nix
@@ -0,0 +1,38 @@
+{ buildPythonPackage
+, fetchPypi
+, lib
+, python3
+}:
+
+buildPythonPackage rec {
+  pname = "elevenlabs";
+  version = "1.2.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-69AoablWAriVaHTdcnmBu0mtFrmjwvWQEZPYOCE2lKo=";
+  };
+
+  nativeBuildInputs = [
+    python3.pkgs.poetry-core
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    httpx
+    ipython
+    pydantic
+    requests
+    typing-extensions
+    websockets
+  ];
+
+  meta = {
+    description = "The official Python API for ElevenLabs Text to Speech.";
+    homepage = "https://elevenlabs.io/docs/api-reference/getting-started";
+    changelog = "https://github.com/elevenlabs/elevenlabs-python/releases/tag/v${version}";
+    mainProgram = "elevenlabs";
+    maintainers = with lib.maintainers; [ ivankovnatsky ];
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bcfb9b58eb98..3ba673bfdd91 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3777,6 +3777,8 @@ self: super: with self; {
 
   elevate = callPackage ../development/python-modules/elevate { };
 
+  elevenlabs = callPackage ../development/python-modules/elevenlabs { };
+
   eliot = callPackage ../development/python-modules/eliot { };
 
   eliqonline = callPackage ../development/python-modules/eliqonline { };
