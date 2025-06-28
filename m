From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vectorcode: mark as broken on aarch64-linux
Date: Sat, 28 Jun 2025 14:30:28 +0000
Message-ID: <420770.patch.1d49e9d6c5cf@nixpkgs.nixlore.dev>
In-Reply-To: <420770@nixpkgs.nixlore.dev>
References: <420770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420770/commits/1d49e9d6c5cf0fb01dea87622f1e8687557513ab
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vectorcode/package.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ve/vectorcode/package.nix b/pkgs/by-name/ve/vectorcode/package.nix
index f58cb9430cbb..7af4424e2569 100644
--- a/pkgs/by-name/ve/vectorcode/package.nix
+++ b/pkgs/by-name/ve/vectorcode/package.nix
@@ -167,12 +167,6 @@ python.pkgs.buildPythonApplication rec {
       };
   '';
 
-  # Test collection breaks on aarch64-linux, because the transitive onnxruntime
-  # tries to read /sys/devices/system/cpu, which does not exist in the sandbox.
-  #
-  # We inherit the issue from chromadb, so inherit its `doCheck` attribute.
-  inherit (python.pkgs.chromadb) doCheck;
-
   pythonImportsCheck = [ "vectorcode" ];
 
   nativeCheckInputs =
@@ -207,5 +201,16 @@ python.pkgs.buildPythonApplication rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ GaetanLepage ];
     mainProgram = "vectorcode";
+    badPlatforms = [
+      # Error in cpuinfo: failed to parse the list of possible processors in /sys/devices/system/cpu/possible
+      # Error in cpuinfo: failed to parse the list of present processors in /sys/devices/system/cpu/present
+      # Error in cpuinfo: failed to parse both lists of possible and present processors
+      # terminate called after throwing an instance of 'onnxruntime::OnnxRuntimeException'
+      #   what():  /build/source/include/onnxruntime/core/common/logging/logging.h:371 static const onnxruntime::logging::Logger& onnxruntime::logging::LoggingManager::DefaultLogger() Attempt to use DefaultLogger but none has been registered.
+      #
+      # Since 0.7.4, disabling `pythonImportsCheck` and `pytestCheckPhase` is not enough anymore.
+      # The error above happens at the end of `pypaInstallPhase`.
+      "aarch64-linux"
+    ];
   };
 }
