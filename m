From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jfmt-java: limit platforms to linux x86_64
Date: Fri, 11 Dec 2026 04:09:36 +0000
Message-ID: <600616.patch.b80c12053b6e@nixpkgs.nixlore.dev>
In-Reply-To: <600616@nixpkgs.nixlore.dev>
References: <600616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600616/commits/b80c12053b6e1dc7600de7f688f82b24681836a1
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Benedikt Ritter <beneritter@gmail.com>
---
 pkgs/by-name/jf/jfmt-java/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/jf/jfmt-java/package.nix b/pkgs/by-name/jf/jfmt-java/package.nix
index b53bbcbd75ac..bb695c30e3cd 100644
--- a/pkgs/by-name/jf/jfmt-java/package.nix
+++ b/pkgs/by-name/jf/jfmt-java/package.nix
@@ -75,6 +75,7 @@ maven_4.buildMavenPackage (finalAttrs: {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ britter ];
     mainProgram = "jfmt";
-    platforms = lib.platforms.linux;
+    # musl libc used by graalvm-ce-musl is only supported for target architecture 'x86_64-linux'.
+    platforms = lib.lists.intersectLists lib.platforms.linux lib.platforms.x86_64;
   };
 })
