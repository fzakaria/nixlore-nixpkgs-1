From: "Lily Foster" <lily@lily.flowers>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] freecad: switch back to isolated config with env vars turned on
Date: Thu, 09 Nov 2023 16:33:53 +0000
Message-ID: <266498.patch.50bee5c144aa@nixpkgs.nixlore.dev>
In-Reply-To: <266498@nixpkgs.nixlore.dev>
References: <266498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266498/commits/50bee5c144aa33c20d43cbb1e062f9ac0fc4fb04
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../freecad/0001-NIXOS-don-t-ignore-PYTHONPATH.patch       | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/graphics/freecad/0001-NIXOS-don-t-ignore-PYTHONPATH.patch b/pkgs/applications/graphics/freecad/0001-NIXOS-don-t-ignore-PYTHONPATH.patch
index 371da24680e0..27e5fb81b8d0 100644
--- a/pkgs/applications/graphics/freecad/0001-NIXOS-don-t-ignore-PYTHONPATH.patch
+++ b/pkgs/applications/graphics/freecad/0001-NIXOS-don-t-ignore-PYTHONPATH.patch
@@ -24,12 +24,13 @@ diff --git a/src/Base/Interpreter.cpp b/src/Base/Interpreter.cpp
 index 52c47168af..9966bd0013 100644
 --- a/src/Base/Interpreter.cpp
 +++ b/src/Base/Interpreter.cpp
-@@ -554,7 +554,7 @@ void initInterpreter(int argc,char *argv[])
+@@ -554,7 +554,9 @@ void initInterpreter(int argc,char *argv[])
  {
      PyStatus status;
      PyConfig config;
--    PyConfig_InitIsolatedConfig(&config);
-+    PyConfig_InitPythonConfig(&config);
+     PyConfig_InitIsolatedConfig(&config);
++    config.isolated = 0;
++    config.use_environment = 1;
  
      status = PyConfig_SetBytesArgv(&config, argc, argv);
      if (PyStatus_Exception(status)) {
