From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.torch: mark as broken on x86_64-darwin
Date: Thu, 02 Jan 2025 16:55:03 +0000
Message-ID: <370299.patch.6aff085dd1a9@nixpkgs.nixlore.dev>
In-Reply-To: <370299@nixpkgs.nixlore.dev>
References: <370299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370299/commits/6aff085dd1a9f7a1c9b71ae02c5f1d35901ebaef
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torch/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
index f85ccc9e85f4..da300074290b 100644
--- a/pkgs/development/python-modules/torch/default.nix
+++ b/pkgs/development/python-modules/torch/default.nix
@@ -746,5 +746,10 @@ buildPythonPackage rec {
       lib.platforms.linux
       ++ lib.optionals (!cudaSupport && !rocmSupport) lib.platforms.darwin;
     broken = builtins.any trivial.id (builtins.attrValues brokenConditions);
+    badPlatforms = [
+      # error: variable length arrays in C++ are a Clang extension [-Werror,-Wvla-cxx-extension]
+      # https://github.com/NixOS/nixpkgs/issues/370298
+      "x86_64-darwin"
+    ];
   };
 }
