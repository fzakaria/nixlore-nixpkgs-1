From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildNimSbom: merge SBOM passthru over initial passthru
Date: Thu, 12 Dec 2024 10:14:27 +0000
Message-ID: <364536.patch.564551dba52b@nixpkgs.nixlore.dev>
In-Reply-To: <364536@nixpkgs.nixlore.dev>
References: <364536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364536/commits/564551dba52bd7245804b00d6efe460610ff85f5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/build-nim-sbom.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/build-nim-sbom.nix b/pkgs/build-support/build-nim-sbom.nix
index ef60ac5a0af8..1a13196f24a0 100644
--- a/pkgs/build-support/build-nim-sbom.nix
+++ b/pkgs/build-support/build-nim-sbom.nix
@@ -169,7 +169,7 @@ let
           inherit (sbom) components;
         });
 
-      passthru = {
+      passthru = passthru // {
         inherit sbom properties nimBin;
       };
     };
