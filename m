From: "div72" <noreply@div72.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] _9base: fix build on x86_64-linux
Date: Tue, 14 Jan 2025 05:37:50 +0000
Message-ID: <373641.patch.3a90ec96a5cb@nixpkgs.nixlore.dev>
In-Reply-To: <373641@nixpkgs.nixlore.dev>
References: <373641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373641/commits/3a90ec96a5cb2506b0e2e08ff29a0228af9ea0ea
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous Darwin breakage due to p9mbtowc also happens on Linux now.

(cherry picked from commit ed59c747b6091c43b7ec9d7ad0e55a1bfc6d22e1)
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
