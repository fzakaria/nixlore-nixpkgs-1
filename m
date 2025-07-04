From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python3Packages.virtualenvwrapper: use --replace-fail, fix indents
Date: Fri, 04 Jul 2025 14:14:46 +0000
Message-ID: <422428.patch.420f7cc4b7d0@nixpkgs.nixlore.dev>
In-Reply-To: <422428@nixpkgs.nixlore.dev>
References: <422428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422428/commits/420f7cc4b7d03749448ab2f3040b870189cf36fd
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualenvwrapper/default.nix             | 67 +++++++++++--------
 1 file changed, 38 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/python-modules/virtualenvwrapper/default.nix b/pkgs/development/python-modules/virtualenvwrapper/default.nix
index 6466e08496f6..051880f356fe 100644
--- a/pkgs/development/python-modules/virtualenvwrapper/default.nix
+++ b/pkgs/development/python-modules/virtualenvwrapper/default.nix
@@ -5,6 +5,8 @@
   pbr,
   pip,
   pkgs,
+  setuptools,
+  setuptools-scm,
   stevedore,
   virtualenv,
   virtualenv-clone,
@@ -14,7 +16,7 @@
 buildPythonPackage rec {
   pname = "virtualenvwrapper";
   version = "6.1.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
@@ -29,51 +31,58 @@ buildPythonPackage rec {
     pip
     pkgs.which
   ];
-  propagatedBuildInputs = [
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
     stevedore
     virtualenv
     virtualenv-clone
   ];
 
   postPatch = ''
-    for file in "virtualenvwrapper.sh" "virtualenvwrapper_lazy.sh"; do
-      substituteInPlace "$file" --replace "which" "${pkgs.which}/bin/which"
+    substituteInPlace "virtualenvwrapper.sh" "virtualenvwrapper_lazy.sh" \
+      --replace-fail "which" "${pkgs.which}/bin/which"
 
-      # We can't set PYTHONPATH in a normal way (like exporting in a wrapper
-      # script) because the user has to evaluate the script and we don't want
-      # modify the global PYTHONPATH which would affect the user's
-      # environment.
-      # Furthermore it isn't possible to just use VIRTUALENVWRAPPER_PYTHON
-      # for this workaround, because this variable is well quoted inside the
-      # shell script.
-      # (the trailing " -" is required to only replace things like these one:
-      # "$VIRTUALENVWRAPPER_PYTHON" -c "import os,[...] and not in
-      # if-statements or anything like that.
-      # ...and yes, this "patch" is hacky :)
-      substituteInPlace "$file" --replace '"$VIRTUALENVWRAPPER_PYTHON" -' 'env PYTHONPATH="$VIRTUALENVWRAPPER_PYTHONPATH" "$VIRTUALENVWRAPPER_PYTHON" -'
-    done
+    # We can't set PYTHONPATH in a normal way (like exporting in a wrapper
+    # script) because the user has to evaluate the script and we don't want
+    # modify the global PYTHONPATH which would affect the user's
+    # environment.
+    # Furthermore it isn't possible to just use VIRTUALENVWRAPPER_PYTHON
+    # for this workaround, because this variable is well quoted inside the
+    # shell script.
+    # (the trailing " -" is required to only replace things like these one:
+    # "$VIRTUALENVWRAPPER_PYTHON" -c "import os,[...] and not in
+    # if-statements or anything like that.
+    # ...and yes, this "patch" is hacky :)
+    substituteInPlace "virtualenvwrapper.sh" --replace-fail \
+      '"$VIRTUALENVWRAPPER_PYTHON" -' \
+      'env PYTHONPATH="$VIRTUALENVWRAPPER_PYTHONPATH" "$VIRTUALENVWRAPPER_PYTHON" -'
   '';
 
   postInstall = ''
-        # This might look like a dirty hack but we can't use the makeWrapper function because
-        # the wrapped file were then called via "exec". The virtualenvwrapper shell scripts
-        # aren't normal executables. Instead, the user has to evaluate them.
+    # This might look like a dirty hack but we can't use the makeWrapper function because
+    # the wrapped file were then called via "exec". The virtualenvwrapper shell scripts
+    # aren't normal executables. Instead, the user has to evaluate them.
 
-        for file in "virtualenvwrapper.sh" "virtualenvwrapper_lazy.sh"; do
-          local wrapper="$out/bin/$file"
-          local wrapped="$out/bin/.$file-wrapped"
-          mv "$wrapper" "$wrapped"
+    for file in "virtualenvwrapper.sh" "virtualenvwrapper_lazy.sh"; do
+      local wrapper="$out/bin/$file"
+      local wrapped="$out/bin/.$file-wrapped"
+      mv "$wrapper" "$wrapped"
 
-          # WARNING: Don't indent the lines below because that would break EOF
-          cat > "$wrapper" << EOF
+      # WARNING: Don't indent the lines below because that would break EOF
+      cat > "$wrapper" << EOF
     export PATH="${python}/bin:\$PATH"
     export VIRTUALENVWRAPPER_PYTHONPATH="$PYTHONPATH:$(toPythonPath $out)"
     source "$wrapped"
     EOF
 
-          chmod -x "$wrapped"
-          chmod +x "$wrapper"
-        done
+      chmod -x "$wrapped"
+      chmod +x "$wrapper"
+    done
   '';
 
   meta = with lib; {
