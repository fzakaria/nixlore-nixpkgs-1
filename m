From: "someplaceguy" <someplaceguy@wizy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] polyml: enable tests
Date: Mon, 30 Oct 2023 15:39:02 +0000
Message-ID: <264385.patch.3e320a2ada9e@nixpkgs.nixlore.dev>
In-Reply-To: <264385@nixpkgs.nixlore.dev>
References: <264385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264385/commits/3e320a2ada9e43ddd32094c3806b3666d9994a3a
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/polyml/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/compilers/polyml/default.nix b/pkgs/development/compilers/polyml/default.nix
index 9cbc72111be1..c82a88bb2793 100644
--- a/pkgs/development/compilers/polyml/default.nix
+++ b/pkgs/development/compilers/polyml/default.nix
@@ -31,6 +31,14 @@ stdenv.mkDerivation rec {
     "--with-gmp"
   ];
 
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+    make check
+    runHook postCheck
+  '';
+
   meta = with lib; {
     description = "Standard ML compiler and interpreter";
     longDescription = ''
