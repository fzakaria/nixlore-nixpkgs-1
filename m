From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ma: fix license
Date: Sun, 11 May 2025 21:17:55 +0000
Message-ID: <406271.patch.ddd4c3c7ba95@nixpkgs.nixlore.dev>
In-Reply-To: <406271@nixpkgs.nixlore.dev>
References: <406271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406271/commits/ddd4c3c7ba95283282cf7e5a79a1a91050a496ac
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot be the only one to have missed where this was declared. (Thanks
to anonymous catgirl for spotting.)
---
 pkgs/by-name/ma/ma/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/ma/package.nix b/pkgs/by-name/ma/ma/package.nix
index 50063cca5c35..63690ba17a9d 100644
--- a/pkgs/by-name/ma/ma/package.nix
+++ b/pkgs/by-name/ma/ma/package.nix
@@ -40,7 +40,9 @@ stdenv.mkDerivation {
     homepage = "http://call-with-current-continuation.org/ma/ma.html";
     mainProgram = "ma";
     maintainers = with lib.maintainers; [ ehmry ];
-    license = lib.licenses.free;
+    # Per the README:
+    # > All of MA's source code is hereby placed in the public domain
+    license = lib.licenses.publicDomain;
     inherit (tclPackages.tk.meta) platforms;
   };
 }
