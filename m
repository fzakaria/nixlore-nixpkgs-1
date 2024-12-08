From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.llama-cpp-python: mark as broken on darwin
Date: Sun, 08 Dec 2024 19:20:35 +0000
Message-ID: <363339.patch.147930bc02be@nixpkgs.nixlore.dev>
In-Reply-To: <363339@nixpkgs.nixlore.dev>
References: <363339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363339/commits/147930bc02be5eba3a7c7090e70ed36a3461f2ec
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llama-cpp-python/default.nix            | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/llama-cpp-python/default.nix b/pkgs/development/python-modules/llama-cpp-python/default.nix
index 579e91866019..b50fbf7ae3b1 100644
--- a/pkgs/development/python-modules/llama-cpp-python/default.nix
+++ b/pkgs/development/python-modules/llama-cpp-python/default.nix
@@ -115,5 +115,12 @@ buildPythonPackage rec {
     changelog = "https://github.com/abetlen/llama-cpp-python/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ kirillrdy ];
+    badPlatforms = [
+      # Segfaults during tests:
+      # tests/test_llama.py .Fatal Python error: Segmentation fault
+      # Current thread 0x00000001f3decf40 (most recent call first):
+      #   File "/private/tmp/nix-build-python3.12-llama-cpp-python-0.3.2.drv-0/source/llama_cpp/_internals.py", line 51 in __init__
+      lib.systems.inspect.patterns.isDarwin
+    ];
   };
 }
