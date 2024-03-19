From: =?utf-8?q?Carl_Thom=C3=A9?= <carlthome@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] torch: set USE_DISTRIBUTED=1 so macOS includes torch.distributed
Date: Tue, 19 Mar 2024 23:32:42 +0000
Message-ID: <297293.patch.1b68475896c5@nixpkgs.nixlore.dev>
In-Reply-To: <297293@nixpkgs.nixlore.dev>
References: <297293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297293/commits/1b68475896c51725259e030787f465f93aa39a37
X-GitHub-Login: carlthome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torch/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
index 10eecd1de99b..f7c32fe62de9 100644
--- a/pkgs/development/python-modules/torch/default.nix
+++ b/pkgs/development/python-modules/torch/default.nix
@@ -244,6 +244,9 @@ in buildPythonPackage rec {
   USE_MKLDNN = setBool mklDnnSupport;
   USE_MKLDNN_CBLAS = setBool mklDnnSupport;
 
+  # Default is 1 for Linux and Windows yet 0 for MacOS. Make them the same.
+  USE_DISTRIBUTED=1
+
   # Avoid using pybind11 from git submodule
   # Also avoids pytorch exporting the headers of pybind11
   USE_SYSTEM_PYBIND11 = true;
