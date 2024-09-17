From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] jabref: pin JDK 21 and OpenJFX 23
Date: Tue, 17 Sep 2024 21:39:54 +0000
Message-ID: <342653.patch.b32d2c0ae73a@nixpkgs.nixlore.dev>
In-Reply-To: <342653@nixpkgs.nixlore.dev>
References: <342653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342653/commits/b32d2c0ae73ac15f91966a1665ddede4a95bdcec
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This requires Java 21 but OpenJFX ≥ 22. As OpenJFX 22 is EOL,
we use OpenJFX 23, which technically only supports down to JDK 21,
but let’s hope for the best.
---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b43ecc8c24f2..24aa362cb3a3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30586,9 +30586,9 @@ with pkgs;
   };
 
   jabref = callPackage ../applications/office/jabref {
-    jdk = jdk.override {
+    jdk = jdk21.override {
       enableJavaFX = true;
-      openjfx = openjfx22.override { withWebKit = true; };
+      openjfx = openjfx23.override { withWebKit = true; };
     };
   };
 
