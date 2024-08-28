From: "bl0v3" <flan@d.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openblas: Enable s390x-linux
Date: Wed, 28 Aug 2024 09:25:49 +0000
Message-ID: <337907.patch.230fed8ac54b@nixpkgs.nixlore.dev>
In-Reply-To: <337907@nixpkgs.nixlore.dev>
References: <337907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337907/commits/230fed8ac54b6f7a385361777f90d26f01c639be
X-GitHub-Login: bolives-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/openblas/default.nix            | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
index e36c92d60b67..43e3f73bc606 100644
--- a/pkgs/development/libraries/science/math/openblas/default.nix
+++ b/pkgs/development/libraries/science/math/openblas/default.nix
@@ -114,6 +114,13 @@ let
       DYNAMIC_ARCH = setDynamicArch false;
       USE_OPENMP = true;
     };
+
+    s390x-linux = {
+      BINARY = 64;
+      TARGET = setTarget "ZARCH_GENERIC";
+      DYNAMIC_ARCH = setDynamicArch true;
+      USE_OPENMP = true;
+    };
   };
 in
 
