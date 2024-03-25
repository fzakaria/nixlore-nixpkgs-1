From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnupg24: fix cross compilation
Date: Mon, 25 Mar 2024 19:03:31 +0000
Message-ID: <298991.patch.d47c6f2b8fc1@nixpkgs.nixlore.dev>
In-Reply-To: <298991@nixpkgs.nixlore.dev>
References: <298991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298991/commits/d47c6f2b8fc15b397dff0b4282e8fc9f143c8a28
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reference: https://dev.gnupg.org/T5034
---
 pkgs/tools/security/gnupg/24.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/gnupg/24.nix b/pkgs/tools/security/gnupg/24.nix
index cc3ae15e9a1c..9791ac8a8c40 100644
--- a/pkgs/tools/security/gnupg/24.nix
+++ b/pkgs/tools/security/gnupg/24.nix
@@ -21,7 +21,11 @@ stdenv.mkDerivation rec {
   };
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
-  nativeBuildInputs = [ pkg-config texinfo ];
+  nativeBuildInputs = [
+    pkg-config
+    texinfo
+    libgpg-error # for gpgrt-config
+  ];
   buildInputs = [
     gettext libassuan libgcrypt libgpg-error libiconv libksba npth
   ] ++ lib.optionals (!enableMinimal) [
