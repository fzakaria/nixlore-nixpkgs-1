From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/25] jsduck: mark broken
Date: Mon, 27 Jan 2025 21:49:53 +0000
Message-ID: <377415.patch.13438d9a3fab@nixpkgs.nixlore.dev>
In-Reply-To: <377415@nixpkgs.nixlore.dev>
References: <377415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377415/commits/13438d9a3fabc4d9d499b584d9c32f5d4aee4bed
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/jsduck/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/js/jsduck/package.nix b/pkgs/by-name/js/jsduck/package.nix
index cbfba38ed8c9..b38f3fb15e79 100644
--- a/pkgs/by-name/js/jsduck/package.nix
+++ b/pkgs/by-name/js/jsduck/package.nix
@@ -39,5 +39,8 @@ stdenv.mkDerivation rec {
       nicknovitski
     ];
     platforms = platforms.unix;
+    # rdiscount fails to compile with:
+    # mktags.c:44:1: error: return type defaults to ‘int’ [-Wimplicit-int]
+    broken = true;
   };
 }
