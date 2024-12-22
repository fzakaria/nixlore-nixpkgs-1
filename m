From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exo: 0-unstable-2024-12-07 -> 0-unstable-2024-12-15
Date: Sun, 22 Dec 2024 09:11:46 +0000
Message-ID: <367058.c2558387134@nixpkgs.nixlore.dev>
In-Reply-To: <367058@nixpkgs.nixlore.dev>
References: <367058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367058#issuecomment-2558387134
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't start for me because python312Packages.grpcio is only at 1.67.0 but exo requires 1.68.0 per https://github.com/exo-explore/exo/blob/main/setup.py#L11
```
Traceback (most recent call last):
  File "/nix/store/myjgr9q43c2sgb9hy4n8ahfqg5lv0v50-exo-0-unstable-2024-12-15/bin/.exo-wrapped", line 6, in <module>
    from exo.main import run
  File "/nix/store/myjgr9q43c2sgb9hy4n8ahfqg5lv0v50-exo-0-unstable-2024-12-15/lib/python3.12/site-packages/exo/main.py", line 21, in <module>
    from exo.networking.grpc.grpc_server import GRPCServer
  File "/nix/store/myjgr9q43c2sgb9hy4n8ahfqg5lv0v50-exo-0-unstable-2024-12-15/lib/python3.12/site-packages/exo/networking/grpc/grpc_server.py", line 7, in <module>
    from . import node_service_pb2_grpc
  File "/nix/store/myjgr9q43c2sgb9hy4n8ahfqg5lv0v50-exo-0-unstable-2024-12-15/lib/python3.12/site-packages/exo/networking/grpc/node_service_pb2_grpc.py", line 19, in <module>
    raise RuntimeError(
RuntimeError: The grpc package installed is at version 1.67.0, but the generated code in node_service_pb2_grpc.py depends on grpcio>=1.68.0. Please upgrade your grpc module to grpcio>=1.68.0 or downgrade your generated code using grpcio-tools<=1.67.0.
```
EDIT: I was able to get exo to run with the following modification to https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ex/exo/package.nix
```diff
diff -u package.nix package-exo.nix 
--- package.nix 2024-12-22 04:32:48.715088934 -0500
+++ package-exo.nix     2024-12-22 04:33:23.871374706 -0500
@@ -5,6 +5,25 @@
   python3Packages,
   unstableGitUpdater,
 }:
+let
+  grpcio = python3Packages.grpcio.overridePythonAttrs (old: rec {
+    version = "1.68.0";
+    src = python3Packages.fetchPypi {
+      pname = "grpcio";
+      inherit version;
+      sha256 = "sha256-fnSD05tKT925kGZx6eohqq1PAxzfw0n+x2vfoeQEVDo=";
+    };
+  });
+  grpcio-tools = python3Packages.grpcio.overridePythonAttrs (old: rec {
+    version = "1.68.0";
+    buildInputs = [ grpcio ];
+    src = python3Packages.fetchPypi {
+      pname = "grpcio_tools";
+      inherit version;
+      sha256 = "sha256-c3gE7CIl3UzCfmM7TKDpY7B5UWG/Z4KF+rZYbpF/2Gc="; 
+    };
+  });
+in
 python3Packages.buildPythonApplication {
   pname = "exo";
   version = "0-unstable-2024-12-15";
```
