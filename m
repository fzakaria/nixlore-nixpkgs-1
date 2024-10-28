From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sv-lang: fix cross compilation
Date: Mon, 28 Oct 2024 14:28:20 +0000
Message-ID: <351901.patch.e7a0b152a6e2@nixpkgs.nixlore.dev>
In-Reply-To: <351901@nixpkgs.nixlore.dev>
References: <351901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351901/commits/e7a0b152a6e2d73d05c04341dc1a9f44453afc30
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/electronics/sv-lang/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/electronics/sv-lang/default.nix b/pkgs/applications/science/electronics/sv-lang/default.nix
index 928cf3059385..2bc5059b8b80 100644
--- a/pkgs/applications/science/electronics/sv-lang/default.nix
+++ b/pkgs/applications/science/electronics/sv-lang/default.nix
@@ -49,15 +49,14 @@ stdenv.mkDerivation rec {
     cmake
     python3
     ninja
-
-    # though only used in tests, cmake will complain its absence when configuring
-    catch2_3
   ];
 
   buildInputs = [
     unordered_dense
     boost182
     fmt_9
+    # though only used in tests, cmake will complain its absence when configuring
+    catch2_3
   ];
 
   # TODO: a mysterious linker error occurs when building the unittests on darwin.
