From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.vllm: Respect NIX_BUILD_CORES
Date: Tue, 04 Feb 2025 22:32:08 +0000
Message-ID: <379430.patch.8f59dceb731c@nixpkgs.nixlore.dev>
In-Reply-To: <379430@nixpkgs.nixlore.dev>
References: <379430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379430/commits/8f59dceb731c3e856b2274189775a865cd054db7
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vllm/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 2963db2c641b..39b16aab8ec1 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -367,6 +367,12 @@ buildPythonPackage rec {
       VLLM_TARGET_DEVICE = "cpu";
     };
 
+  preConfigure = ''
+    # See: https://github.com/vllm-project/vllm/blob/v0.7.1/setup.py#L75-L109
+    # There's also NVCC_THREADS but Nix/Nixpkgs doesn't really have this concept.
+    export MAX_JOBS="$NIX_BUILD_CORES"
+  '';
+
   pythonRelaxDeps = true;
 
   pythonImportsCheck = [ "vllm" ];
