From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] doc: document pkgs.python3.packages.toPythonModule
Date: Fri, 09 Aug 2024 13:28:37 +0000
Message-ID: <333450.patch.c3c520a2236a@nixpkgs.nixlore.dev>
In-Reply-To: <333450@nixpkgs.nixlore.dev>
References: <333450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333450/commits/c3c520a2236a3de7e65df18267393cc779ba1ba2
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python/python-packages-base.nix           | 38 ++++++++++++++++++-
 1 file changed, 37 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
index a807b6e6e33c..cf5d52b0d54c 100644
--- a/pkgs/development/interpreters/python/python-packages-base.nix
+++ b/pkgs/development/interpreters/python/python-packages-base.nix
@@ -61,7 +61,43 @@ let
 
   removePythonPrefix = lib.removePrefix namePrefix;
 
-  # Convert derivation to a Python module.
+  /**
+    A function that takes a Python package and returns a new derivation that can be used as a Python module
+
+    # Inputs
+
+    `drv` (derivation)
+    : The derivation to convert to a python module
+
+    # Type
+    ```
+    derivation -> derivation
+    ```
+
+    # Example
+    :::{.example}
+    ## Using `toPythonModule` to provide `home-assistant` as a library to a python script.
+    ```python
+    # main.py
+    import homeassistant
+
+    print("Hello ", homeassistant)
+    ```
+
+    ```nix
+    pkgs.writers.writePython3Bin "hello-home-assistant" {
+      libraries = [
+        (pkgs.python3Packages.toPythonModule pkgs.home-assistant)
+      ];
+    } ./main.py;
+    ```
+
+    ```bash
+    ./result/bin/hello-home-assistant
+    Hello <module 'homeassistant' from '/nix/store/zzf1q2h482kw82f23qp4vz8gw8s15rr6-python3-3.12.4-env/lib/python3.12/site-packages/homeassistant/__init__.py'>
+    ```
+    :::
+  */
   toPythonModule = drv:
     drv.overrideAttrs( oldAttrs: {
       # Use passthru in order to prevent rebuilds when possible.
