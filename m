From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] taler-exchange: add passthru.tests
Date: Wed, 27 Nov 2024 15:43:21 +0000
Message-ID: <359602.patch.2cc0985f29da@nixpkgs.nixlore.dev>
In-Reply-To: <359602@nixpkgs.nixlore.dev>
References: <359602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359602/commits/2cc0985f29da8ea7e1d9154bb1c037030a0ed295
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taler-exchange/package.nix    |  2 +
 pkgs/by-name/ta/taler-exchange/sphinx.nix     | 58 +++++++++++++++++
 .../ta/taler-exchange/test-scripts.nix        | 62 +++++++++++++++++++
 3 files changed, 122 insertions(+)
 create mode 100644 pkgs/by-name/ta/taler-exchange/sphinx.nix
 create mode 100644 pkgs/by-name/ta/taler-exchange/test-scripts.nix

diff --git a/pkgs/by-name/ta/taler-exchange/package.nix b/pkgs/by-name/ta/taler-exchange/package.nix
index 365fd3ca4b3e..a06255951bf6 100644
--- a/pkgs/by-name/ta/taler-exchange/package.nix
+++ b/pkgs/by-name/ta/taler-exchange/package.nix
@@ -183,6 +183,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   checkTarget = "check";
 
+  passthru.tests.scripts = callPackage ./test-scripts.nix { };
+
   outputs = [
     "out"
     "auditor"
diff --git a/pkgs/by-name/ta/taler-exchange/sphinx.nix b/pkgs/by-name/ta/taler-exchange/sphinx.nix
new file mode 100644
index 000000000000..e779b7bfcf19
--- /dev/null
+++ b/pkgs/by-name/ta/taler-exchange/sphinx.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "sphinx-markdown-builder";
+  version = "0.6.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "liran-funaro";
+    repo = "sphinx-markdown-builder";
+    rev = version;
+    hash = "sha256-hrXuLfICiWVmC1HUypfhbW92YRmqzFY8nHVEWhTAJ6c=";
+  };
+
+  build-system = with python3.pkgs; [
+    setuptools
+    wheel
+  ];
+
+  dependencies = with python3.pkgs; [
+    docutils
+    sphinx
+    tabulate
+  ];
+
+  optional-dependencies = with python3.pkgs; {
+    dev = [
+      black
+      bumpver
+      coveralls
+      flake8
+      isort
+      pip-tools
+      pylint
+      pytest
+      pytest-cov
+      sphinx
+      sphinxcontrib-httpdomain
+      sphinxcontrib-plantuml
+    ];
+  };
+
+  pythonImportsCheck = [
+    "sphinx_markdown_builder"
+  ];
+
+  meta = {
+    description = "A Sphinx extension to add markdown generation support";
+    homepage = "https://github.com/liran-funaro/sphinx-markdown-builder";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ];
+    mainProgram = "sphinx-markdown-builder";
+  };
+}
diff --git a/pkgs/by-name/ta/taler-exchange/test-scripts.nix b/pkgs/by-name/ta/taler-exchange/test-scripts.nix
new file mode 100644
index 000000000000..9474c72f3109
--- /dev/null
+++ b/pkgs/by-name/ta/taler-exchange/test-scripts.nix
@@ -0,0 +1,62 @@
+{
+  runCommand,
+  taler-exchange,
+
+  callPackage,
+}:
+runCommand "taler-exchange-test-scripts"
+  {
+    inherit (taler-exchange) src;
+    nativeBuildInputs = [
+      taler-exchange
+      taler-exchange.terms
+      # FIX: remove after https://github.com/NixOS/nixpkgs/pull/357535
+      (callPackage ./sphinx.nix { })
+    ];
+  }
+  ''
+    # NOTE:
+    # - taler-exchange-kyc-persona-converter.sh: works, but requires internet for downloading image
+    # - taler-exchange-kyc-kycaid-converter: untested, requires Authentication token
+    # - taler-audit: untested, requires exchange setup
+
+    set -ex
+
+    HOME="$(mktemp -d)"
+    export TALER_HOME="$HOME/.config"
+    export TALER_CONF="$TALER_HOME/taler.conf"
+
+    export TERMS_DIR="$TALER_HOME/terms"
+    export LOCALEDIR="$TALER_HOME/locale"
+
+    mkdir -p "$TERMS_DIR" "$LOCALEDIR"
+    install \
+      -D "$src/contrib/locale/de/LC_MESSAGES/exchange-tos-v0.po" \
+      -t "$LOCALEDIR/de/LC_MESSAGES"
+
+    touch "$TALER_CONF"
+    taler-config -c "$TALER_CONF" -s taler -o currency -V KUDOS
+    taler-config -c "$TALER_CONF" -s PATHS -o LOCALEDIR -V "$LOCALEDIR"
+    taler-config -c "$TALER_CONF" -s exchange -o TERMS_DIR -V "$TERMS_DIR"
+
+    taler-terms-generator \
+      -L "$LOCALEDIR" \
+      -o "$TERMS_DIR" \
+      -i "$src/contrib/exchange-tos-v0.rst"
+
+    for script in taler-exchange-helper-measure-test-{form,oauth}; do
+        echo '{"attributes": {"full_name":"", "birthdate":""}}' | $script
+    done
+
+    for script in taler-exchange-kyc-oauth2-{nda,test-converter}.sh; do
+        echo '{"status":"success", "data":{"id":"","last_name":"","first_name":"","phone":""}}' | $script
+    done
+
+    echo '{"full_name":"", "birthdate":""}' | taler-exchange-helper-converter-oauth2-test-full_name
+    echo '{"pep":false}' | taler-exchange-kyc-aml-pep-trigger.sh
+    echo '{"id":"", "address":"", "address_type":"email","address_expiration":""}' | taler-exchange-kyc-oauth2-challenger.sh
+    echo '{"included": [{"type":"verification/government-id", "attributes":{"status":"passed", "front-photo-url":""}}]}' | taler-exchange-kyc-persona-converter.sh
+
+    mkdir $out
+    echo success > $out/${taler-exchange.version}
+  ''
