From: "Sergei Zimmerman" <xokdvium@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] edgetx: refactor src attribute
Date: Mon, 14 Apr 2025 23:52:49 +0000
Message-ID: <398715.patch.7ab6179a39aa@nixpkgs.nixlore.dev>
In-Reply-To: <398715@nixpkgs.nixlore.dev>
References: <398715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398715/commits/7ab6179a39aaf019cf37d8f8ef199233f7af0da1
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Remove repo = pname
- Migrate `rev` -> `tag`
---
 pkgs/by-name/ed/edgetx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ed/edgetx/package.nix b/pkgs/by-name/ed/edgetx/package.nix
index 7f72d3833b26..9bb99677cabe 100644
--- a/pkgs/by-name/ed/edgetx/package.nix
+++ b/pkgs/by-name/ed/edgetx/package.nix
@@ -17,8 +17,8 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     owner = "EdgeTX";
-    repo = pname;
-    rev = "v${version}";
+    repo = "edgetx";
+    tag = "v${version}";
     fetchSubmodules = true;
     hash = "sha256-bKMAyONy1Udd+2nDVEMrtIsnfqrNuBVMWU7nCqvZ+3E=";
   };
