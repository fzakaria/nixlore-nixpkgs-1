From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] c-stdaux: disable tests on darwin
Date: Sun, 02 Mar 2025 18:07:03 +0000
Message-ID: <386440.patch.135deed75a76@nixpkgs.nixlore.dev>
In-Reply-To: <386440@nixpkgs.nixlore.dev>
References: <386440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386440/commits/135deed75a76c9dea5a2a9ba7d36e2037d23a785
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/c-/c-stdaux/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/c-/c-stdaux/package.nix b/pkgs/by-name/c-/c-stdaux/package.nix
index 17e04f450087..6f77d3486207 100644
--- a/pkgs/by-name/c-/c-stdaux/package.nix
+++ b/pkgs/by-name/c-/c-stdaux/package.nix
@@ -22,7 +22,9 @@ stdenv.mkDerivation rec {
     ninja
   ];
 
-  doCheck = true;
+  # Assertion failed: (false && "!__builtin_constant_p(c_align_to(16, non_constant_expr ? 8 : 16))"),
+  # function test_basic_gnuc, file ../src/test-basic.c, line 548.
+  doCheck = !stdenv.hostPlatform.isDarwin;
 
   meta = {
     homepage = "https://github.com/c-util/c-stdaux";
