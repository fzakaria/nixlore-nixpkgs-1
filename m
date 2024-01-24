From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvino: pin gcc12 until upstream supports gcc13
Date: Wed, 24 Jan 2024 14:15:08 +0000
Message-ID: <283512.patch.a7ad7ba815d0@nixpkgs.nixlore.dev>
In-Reply-To: <283512@nixpkgs.nixlore.dev>
References: <283512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283512/commits/a7ad7ba815d071fdf23308ee86a0db1f413b6369
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 70421bfffb60..bd9f4cd1731d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -41681,6 +41681,7 @@ with pkgs;
 
   openvino = callPackage ../development/libraries/openvino {
     python = python3;
+    stdenv = stdenvAdapters.useLibsFrom stdenv gcc12Stdenv;
   };
 
   phonetisaurus = callPackage ../development/libraries/phonetisaurus {
