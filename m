From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.onnxruntime: mark as broken on aarch64-linux
Date: Fri, 13 Jun 2025 12:28:52 +0000
Message-ID: <416434.patch.f33f2a84f8c8@nixpkgs.nixlore.dev>
In-Reply-To: <416434@nixpkgs.nixlore.dev>
References: <416434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416434/commits/f33f2a84f8c846bd90afb3ee4b3f99e6e3840950
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/onnxruntime/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/onnxruntime/default.nix b/pkgs/development/python-modules/onnxruntime/default.nix
index 1de9d7d92c42..1621468da084 100644
--- a/pkgs/development/python-modules/onnxruntime/default.nix
+++ b/pkgs/development/python-modules/onnxruntime/default.nix
@@ -79,5 +79,12 @@ buildPythonPackage {
     # sympy
   ];
 
-  meta = onnxruntime.meta;
+  meta = onnxruntime.meta // {
+    badPlatforms = (onnxruntime.meta.badPlatforms or [ ]) ++ [
+      # Many downstream packages (vectorcode for e.g.) crash when importing `onnxruntime`:
+      # in onnxruntime/capi/_pybind_state.py
+      # Fatal Python error: Aborted
+      "aarch64-linux"
+    ];
+  };
 }
