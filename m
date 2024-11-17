From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.spacy-curated-transformers: init at 0.3.0
Date: Sun, 17 Nov 2024 13:05:10 +0000
Message-ID: <356705.patch.a1accfb8f504@nixpkgs.nixlore.dev>
In-Reply-To: <356705@nixpkgs.nixlore.dev>
References: <356705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356705/commits/a1accfb8f5040bd28cd0a36d05ee61e219f10175
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../spacy-curated-transformers/default.nix    | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/spacy-curated-transformers/default.nix

diff --git a/pkgs/development/python-modules/spacy-curated-transformers/default.nix b/pkgs/development/python-modules/spacy-curated-transformers/default.nix
new file mode 100644
index 000000000000..1a2cea820e5c
--- /dev/null
+++ b/pkgs/development/python-modules/spacy-curated-transformers/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  curated-tokenizers,
+  curated-transformers,
+  spacy,
+  torch,
+}:
+
+buildPythonPackage rec {
+  pname = "spacy-curated-transformers";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "explosion";
+    repo = "spacy-curated-transformers";
+    tag = "release-v${version}";
+    hash = "sha256-3LL0ofVsyacMzLJtttg0Tl9SlkPex7TwWL/HVF4WkfI=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    curated-tokenizers
+    curated-transformers
+    spacy
+    torch
+  ];
+
+  # Unit tests are hard to use, since most tests rely on downloading
+  # models from Hugging Face Hub.
+  pythonImportCheck = [ "spacy_curated_transformers" ];
+
+  meta = with lib; {
+    description = "spaCy entry points for Curated Transformers";
+    homepage = "https://github.com/explosion/spacy-curated-transformers";
+    changelog = "https://github.com/explosion/spacy-curated-transformers/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ danieldk ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6af7b60b7a02..c91cf17d463b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15055,6 +15055,8 @@ self: super: with self; {
 
   spacy-alignments = callPackage ../development/python-modules/spacy-alignments { };
 
+  spacy-curated-transformers = callPackage ../development/python-modules/spacy-curated-transformers { };
+
   spacy-legacy = callPackage ../development/python-modules/spacy/legacy.nix { };
 
   spacy-loggers = callPackage ../development/python-modules/spacy-loggers { };
