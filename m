From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.llama-cpp-python: mark as broken on aarch64-linux
Date: Mon, 27 Jan 2025 07:33:26 +0000
Message-ID: <377229.patch.67b05da39d11@nixpkgs.nixlore.dev>
In-Reply-To: <377229@nixpkgs.nixlore.dev>
References: <377229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377229/commits/67b05da39d11a2114f8d916de33d43bd5281b8c6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llama-cpp-python/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/llama-cpp-python/default.nix b/pkgs/development/python-modules/llama-cpp-python/default.nix
index f7137c0778ee..ec69378235e6 100644
--- a/pkgs/development/python-modules/llama-cpp-python/default.nix
+++ b/pkgs/development/python-modules/llama-cpp-python/default.nix
@@ -114,6 +114,9 @@ buildPythonPackage rec {
       # Current thread 0x00000001f3decf40 (most recent call first):
       #   File "/private/tmp/nix-build-python3.12-llama-cpp-python-0.3.2.drv-0/source/llama_cpp/_internals.py", line 51 in __init__
       lib.systems.inspect.patterns.isDarwin
+
+      # cc1: error: unknown value ‘native+nodotprod+noi8mm+nosve’ for ‘-mcpu’
+      "aarch64-linux"
     ];
   };
 }
