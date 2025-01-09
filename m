From: "div72" <noreply@div72.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] _9base: fix build on x86_64-linux
Date: Thu, 09 Jan 2025 08:29:39 +0000
Message-ID: <372313.patch.ed59c747b609@nixpkgs.nixlore.dev>
In-Reply-To: <372313@nixpkgs.nixlore.dev>
References: <372313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372313/commits/ed59c747b6091c43b7ec9d7ad0e55a1bfc6d22e1
X-GitHub-Login: div72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous Darwin breakage due to p9mbtowc also happens on Linux now.
---
 pkgs/by-name/_9/_9base/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/_9/_9base/package.nix b/pkgs/by-name/_9/_9base/package.nix
index 983b569062bc..f6595fe5fdef 100644
--- a/pkgs/by-name/_9/_9base/package.nix
+++ b/pkgs/by-name/_9/_9base/package.nix
@@ -49,8 +49,6 @@ stdenv.mkDerivation {
       # hide really common warning that floods the logs:
       #   warning: #warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE"
       "-D_DEFAULT_SOURCE"
-    ]
-    ++ lib.optionals stdenv.cc.isClang [
       # error: call to undeclared function 'p9mbtowc'; ISO C99 and later do not support implicit function declarations
       "-Wno-error=implicit-function-declaration"
     ]
