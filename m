From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] manual: Use a `postPatch` instead of a `patchPhase`
Date: Mon, 10 Jun 2024 08:55:56 +0000
Message-ID: <318737.patch.45991097c514@nixpkgs.nixlore.dev>
In-Reply-To: <318737@nixpkgs.nixlore.dev>
References: <318737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318737/commits/45991097c5140990575ff61aa05d9604c1258ada
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/build-helpers/special/checkpoint-build.section.md | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/doc/build-helpers/special/checkpoint-build.section.md b/doc/build-helpers/special/checkpoint-build.section.md
index d2496ab37610..3960a64dfc8e 100644
--- a/doc/build-helpers/special/checkpoint-build.section.md
+++ b/doc/build-helpers/special/checkpoint-build.section.md
@@ -37,12 +37,8 @@ let
   helloCheckpoint = prepareCheckpointBuild pkgs.hello;
   changedHello = pkgs.hello.overrideAttrs (_: {
     doCheck = false;
-    patchPhase = ''
-      runHook prePatch
-
+    postPatch = ''
       sed -i 's/Hello, world!/Hello, Nix!/g' src/hello.c
-
-      runHook postPatch
     '';
   });
 in
