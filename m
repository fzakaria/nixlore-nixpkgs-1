From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jfmt-java: limit platforms to linux x86_64
Date: Fri, 11 Dec 2026 04:09:36 +0000
Message-ID: <600616.patch.c37d37b260f2@nixpkgs.nixlore.dev>
In-Reply-To: <600616@nixpkgs.nixlore.dev>
References: <600616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600616/commits/c37d37b260f27646b63550895470206fc855d3a1
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211040936.o0VnNo7nSQc_NeTv8SjcgZzsYk5TS0Q3VLj4myqa03s@z>

---
 pkgs/by-name/jf/jfmt-java/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/jf/jfmt-java/package.nix b/pkgs/by-name/jf/jfmt-java/package.nix
index b53bbcbd75ac..336c23140d2d 100644
--- a/pkgs/by-name/jf/jfmt-java/package.nix
+++ b/pkgs/by-name/jf/jfmt-java/package.nix
@@ -75,6 +75,7 @@ maven_4.buildMavenPackage (finalAttrs: {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ britter ];
     mainProgram = "jfmt";
-    platforms = lib.platforms.linux;
+    # Error: The musl libc is not supported for target architecture 'aarch64'. Currently, only AMD64 is supported.
+    platforms = lib.lists.intersectLists lib.platforms.linux lib.platforms.x86_64;
   };
 })
