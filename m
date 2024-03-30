From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] pyp: "revert" build-system to nativeBuildInputs
Date: Sat, 30 Mar 2024 21:33:05 +0000
Message-ID: <300325.patch.f58f31b5c09a@nixpkgs.nixlore.dev>
In-Reply-To: <300325@nixpkgs.nixlore.dev>
References: <300325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300325/commits/f58f31b5c09ac3d6610688c23f36b03086f87128
X-GitHub-Login: florentinl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because it is not existent on the past.
---
 pkgs/by-name/py/pyp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/py/pyp/package.nix b/pkgs/by-name/py/pyp/package.nix
index 08f3fdc63d49..761e698711ff 100644
--- a/pkgs/by-name/py/pyp/package.nix
+++ b/pkgs/by-name/py/pyp/package.nix
@@ -20,7 +20,7 @@ let
 
     pyproject = true;
 
-    build-system = with pythonPackages; [
+    nativeBuildInputs = with pythonPackages; [
       flit-core
     ];
 
@@ -53,7 +53,7 @@ let
       changelog = "https://github.com/hauntsaninja/pyp/blob/${finalAttrs.version}/CHANGELOG.md";
       license = with lib.licenses; [ mit ];
       mainProgram = "pyp";
-      maintainers = with lib.maintainers; [ rmcgibbo AndersonTorres ];
+      maintainers = with lib.maintainers; [ AndersonTorres ];
     };
   };
 in
