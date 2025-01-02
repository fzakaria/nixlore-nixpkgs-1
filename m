From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] fastjet: fix cross build
Date: Thu, 02 Jan 2025 14:38:31 +0000
Message-ID: <370256.patch.172d46ee3c77@nixpkgs.nixlore.dev>
In-Reply-To: <370256@nixpkgs.nixlore.dev>
References: <370256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370256/commits/172d46ee3c773fa212c13e71d73ded157dde2960
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastjet/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/fa/fastjet/package.nix b/pkgs/by-name/fa/fastjet/package.nix
index cdb7394c9688..f64e8acad983 100644
--- a/pkgs/by-name/fa/fastjet/package.nix
+++ b/pkgs/by-name/fa/fastjet/package.nix
@@ -15,6 +15,10 @@ stdenv.mkDerivation rec {
     hash = "sha256-zBdUcb+rhla4xhg6jl6a0F1fdQbkbzISqagjCQW49qM=";
   };
 
+  postPatch = ''
+    patchShebangs --build fastjet-config.in
+  '';
+
   buildInputs = lib.optional withPython python;
 
   configureFlags = [
