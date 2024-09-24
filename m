From: =?utf-8?q?Kier=C3=A1n_Meinhardt?= <kmein@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.cltk: init at 1.3.0
Date: Tue, 24 Sep 2024 18:06:33 +0000
Message-ID: <344260.patch.6ce7cb859e5f@nixpkgs.nixlore.dev>
In-Reply-To: <344260@nixpkgs.nixlore.dev>
References: <344260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344260/commits/6ce7cb859e5f09e94fe5e578c52fd250ea0c34ba
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cltk/default.nix           | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/cltk/default.nix

diff --git a/pkgs/development/python-modules/cltk/default.nix b/pkgs/development/python-modules/cltk/default.nix
new file mode 100644
index 000000000000..c1f88ddfa326
--- /dev/null
+++ b/pkgs/development/python-modules/cltk/default.nix
@@ -0,0 +1,65 @@
+{
+  buildPythonPackage,
+  lib,
+  fetchPypi,
+  gitpython,
+  gensim,
+  tqdm,
+  torch,
+  stringcase,
+  stanza,
+  spacy,
+  scipy,
+  scikit-learn,
+  requests,
+  rapidfuzz,
+  pyyaml,
+  nltk,
+  boltons,
+  poetry-core,
+  greek-accentuation,
+}:
+buildPythonPackage rec {
+  pname = "cltk";
+  format = "pyproject";
+  version = "1.3.0";
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-jAxvToUIo333HSVQDYVyUBY3YP+m1RnlNGelcvktp6s=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "poetry>=1.1.13" poetry-core \
+      --replace-fail "poetry.masonry.api" "poetry.core.masonry.api" \
+      --replace-fail 'scipy = "<1.13.0"' 'scipy = "^1"' \
+      --replace-fail 'boltons = "^21.0.0"' 'boltons = "^24.0.0"'
+  '';
+
+  propagatedBuildInputs = [
+    gitpython
+    gensim
+    boltons
+    greek-accentuation
+    pyyaml
+    nltk
+    rapidfuzz
+    requests
+    scikit-learn
+    scipy
+    spacy
+    stanza
+    stringcase
+    torch
+    tqdm
+  ];
+
+  nativeBuildInputs = [ poetry-core ];
+
+  meta = with lib; {
+    description = "Natural language processing (NLP) framework for pre-modern languages";
+    homepage = "https://cltk.org";
+    license = licenses.mit;
+    maintainers = with maintainers; [ kmein ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6fa0edb293d5..4a90ea25d8d8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2327,6 +2327,8 @@ self: super: with self; {
 
   cloup = callPackage ../development/python-modules/cloup { };
 
+  cltk = callPackage ../development/python-modules/cltk { };
+
   clustershell = callPackage ../development/python-modules/clustershell { };
 
   clvm = throw "clvm has been removed. see https://github.com/NixOS/nixpkgs/pull/270254";
