From: "Martin Fink" <martin@finkmartin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.systems.architectures: add sierra forest
Date: Wed, 19 Feb 2025 14:39:54 +0000
Message-ID: <383401.patch.9130020dcc31@nixpkgs.nixlore.dev>
In-Reply-To: <383401@nixpkgs.nixlore.dev>
References: <383401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383401/commits/9130020dcc31582455f81b7a5576b68300238e3c
X-GitHub-Login: martin-fink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/architectures.nix             | 2 ++
 pkgs/build-support/cc-wrapper/default.nix | 1 +
 2 files changed, 3 insertions(+)

diff --git a/lib/systems/architectures.nix b/lib/systems/architectures.nix
index d277ac9ce70f..a448398449d3 100644
--- a/lib/systems/architectures.nix
+++ b/lib/systems/architectures.nix
@@ -29,6 +29,7 @@ rec {
     alderlake      = [ "sse3" "ssse3" "sse4_1" "sse4_2"         "aes" "avx" "avx2"          "fma"        ];
     sapphirerapids = [ "sse3" "ssse3" "sse4_1" "sse4_2"         "aes" "avx" "avx2" "avx512" "fma"        ];
     emeraldrapids  = [ "sse3" "ssse3" "sse4_1" "sse4_2"         "aes" "avx" "avx2" "avx512" "fma"        ];
+    sierraforest   = [ "sse3" "ssse3" "sse4_1" "sse4_2"         "aes" "avx" "avx2"          "fma"        ];
     # x86_64 AMD
     btver1         = [ "sse3" "ssse3" "sse4_1" "sse4_2"                                                  ];
     btver2         = [ "sse3" "ssse3" "sse4_1" "sse4_2"         "aes" "avx"                              ];
@@ -82,6 +83,7 @@ rec {
 
     # CX16 does not exist on alderlake, while it does on nearly all other intel CPUs
     alderlake      = [ ];
+    sierraforest   = [ "alderlake"      ] ++ inferiors.alderlake;
 
     # x86_64 AMD
     # TODO: fill this (need testing)
diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 134fe3782799..23a6319ba1eb 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -166,6 +166,7 @@ let
         alderlake      = versionAtLeast ccVersion "12.0";
         sapphirerapids = versionAtLeast ccVersion "11.0";
         emeraldrapids  = versionAtLeast ccVersion "13.0";
+        sierraforest   = versionAtLeast ccVersion "13.0";
 
         # AMD
         znver1         = true;
