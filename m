From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] olm: mark vulnerable
Date: Wed, 14 Aug 2024 14:00:41 +0000
Message-ID: <334627.patch.b6c01b883136@nixpkgs.nixlore.dev>
In-Reply-To: <334627@nixpkgs.nixlore.dev>
References: <334627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334627/commits/b6c01b8831366a213f9fbd4f735d2d8582fa1845
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://soatok.blog/2024/08/14/security-issues-in-matrixs-olm-library/
---
 pkgs/development/libraries/olm/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/olm/default.nix b/pkgs/development/libraries/olm/default.nix
index bb7553c2eb3e..9b160be077af 100644
--- a/pkgs/development/libraries/olm/default.nix
+++ b/pkgs/development/libraries/olm/default.nix
@@ -27,5 +27,8 @@ stdenv.mkDerivation rec {
     homepage = "https://gitlab.matrix.org/matrix-org/olm";
     license = licenses.asl20;
     maintainers = with maintainers; [ tilpner oxzi ];
+    knownVulnerabilities = [
+      "libolm has been deprecated and is affected by various security issues, that will not be fixed: https://soatok.blog/2024/08/14/security-issues-in-matrixs-olm-library/"
+    ];
   };
 }
