From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchutils: fix cross build
Date: Thu, 02 Jan 2025 15:42:22 +0000
Message-ID: <370286.patch.d7a5f005944c@nixpkgs.nixlore.dev>
In-Reply-To: <370286@nixpkgs.nixlore.dev>
References: <370286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370286/commits/d7a5f005944c4e6f524665b2154c523d1c0de8d0
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fetchutils/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fe/fetchutils/package.nix b/pkgs/by-name/fe/fetchutils/package.nix
index f9b5954488b1..05c2412d2c02 100644
--- a/pkgs/by-name/fe/fetchutils/package.nix
+++ b/pkgs/by-name/fe/fetchutils/package.nix
@@ -17,9 +17,12 @@ stdenvNoCC.mkDerivation rec {
     sha256 = "sha256-ONrVZC6GBV5v3TeBekW9ybZjDHF3FNyXw1rYknqKRbk=";
   };
 
+  nativeBuildInputs = [
+    scdoc
+  ];
+
   buildInputs = [
     bash
-    scdoc
   ];
 
   installFlags = [ "PREFIX=$(out)/" ];
