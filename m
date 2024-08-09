From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ToPyhonModule: use simple opencv example
Date: Fri, 09 Aug 2024 13:28:40 +0000
Message-ID: <333450.patch.dda6089b372d@nixpkgs.nixlore.dev>
In-Reply-To: <333450@nixpkgs.nixlore.dev>
References: <333450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333450/commits/dda6089b372d87364c6a42b95133b0f1f97fdab3
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python/python-packages-base.nix           | 21 +++++++------------
 1 file changed, 7 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
index ca379b3b08af..2fd2f71d0fc7 100644
--- a/pkgs/development/interpreters/python/python-packages-base.nix
+++ b/pkgs/development/interpreters/python/python-packages-base.nix
@@ -95,25 +95,18 @@ let
 
     # Example
     :::{.example}
-    ## Using `toPythonModule` to provide `home-assistant` as a library to a python script.
-    ```python
-    # main.py
-    import homeassistant
-
-    print("Hello ", homeassistant)
-    ```
+    ## Using `toPythonModule` to provide `opencv` as a library to a python script.
 
     ```nix
-    pkgs.writers.writePython3Bin "hello-home-assistant" {
-      libraries = [
-        (pkgs.python3Packages.toPythonModule pkgs.home-assistant)
-      ];
-    } ./main.py;
+    pkgs.python3.withPackages (ps: [
+      (ps.toPythonModule (pkgs.opencv.override { enablePython = true; pythonPackages = ps; } ))
+    ])
+    ->
+    out -> /nix/store/sixwhy65vfvlhacgf2c3gnxm1sjp6if1-python3-3.12.4-env
     ```
 
     ```bash
-    ./result/bin/hello-home-assistant
-    Hello <module 'homeassistant' from '/nix/store/zzf1q2h482kw82f23qp4vz8gw8s15rr6-python3-3.12.4-env/lib/python3.12/site-packages/homeassistant/__init__.py'>
+    ./result/bin/python -c "import cv2"
     ```
     :::
   */
