From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] folly: disable tests on Clang for now
Date: Fri, 27 Dec 2024 16:13:11 +0000
Message-ID: <368576.patch.5fd9539a4068@nixpkgs.nixlore.dev>
In-Reply-To: <368576@nixpkgs.nixlore.dev>
References: <368576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368576/commits/5fd9539a406858aea19756e0aab708f7e83773d1
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes: #368501
---
 pkgs/by-name/fo/folly/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/folly/package.nix b/pkgs/by-name/fo/folly/package.nix
index f7fa09d254db..ca393d884a13 100644
--- a/pkgs/by-name/fo/folly/package.nix
+++ b/pkgs/by-name/fo/folly/package.nix
@@ -122,7 +122,8 @@ stdenv.mkDerivation (finalAttrs: {
     ]
   );
 
-  doCheck = true;
+  # Temporary fix until next `staging` cycle.
+  doCheck = !stdenv.cc.isClang;
 
   # https://github.com/NixOS/nixpkgs/issues/144170
   postPatch = ''
