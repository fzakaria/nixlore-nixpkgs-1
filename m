From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _9base: mark broken for x86_64-darwin
Date: Sun, 21 Jan 2024 16:48:42 +0000
Message-ID: <282643.patch.0829c22eab2f@nixpkgs.nixlore.dev>
In-Reply-To: <282643@nixpkgs.nixlore.dev>
References: <282643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282643/commits/0829c22eab2f33a5f24fe309848d7212161b4c48
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking issue: https://github.com/NixOS/nixpkgs/issues/282641

error: call to undeclared function 'p9mbtowc'

Log: https://hydra.nixos.org/build/246581677/nixlog/1
---
 pkgs/by-name/_9/_9base/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/_9/_9base/package.nix b/pkgs/by-name/_9/_9base/package.nix
index 809b9da39af4..9bbda72274a9 100644
--- a/pkgs/by-name/_9/_9base/package.nix
+++ b/pkgs/by-name/_9/_9base/package.nix
@@ -70,8 +70,11 @@ stdenv.mkDerivation {
     license = with licenses; [ mit /* and */ lpl-102 ];
     maintainers = with maintainers; [ jk ];
     platforms = platforms.unix;
+    # Broken for x86_64-darwin at 2024-01-21
+    # error: call to undeclared function 'p9mbtowc'
+    # Tracking issue: https://github.com/NixOS/nixpkgs/issues/282641
     # needs additional work to support aarch64-darwin
     # due to usage of _DARWIN_NO_64_BIT_INODE
-    broken = stdenv.isAarch64 && stdenv.isDarwin;
+    broken = stdenv.isDarwin;
   };
 }
