From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_02/15]_zulu:_don=E2=80=99t_depend_on_OpenJDK=E2=80=99s_`?= =?utf-8?q?meta.nix`?=
Date: Wed, 23 Oct 2024 15:43:44 +0000
Message-ID: <350736.patch.82fc758e95d7@nixpkgs.nixlore.dev>
In-Reply-To: <350736@nixpkgs.nixlore.dev>
References: <350736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350736/commits/82fc758e95d7ea2810b8fa1dc374b8c8142b59ff
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is about to go away.
---
 pkgs/development/compilers/zulu/common.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/zulu/common.nix b/pkgs/development/compilers/zulu/common.nix
index f1d0f43325f4..f8127b2b7450 100644
--- a/pkgs/development/compilers/zulu/common.nix
+++ b/pkgs/development/compilers/zulu/common.nix
@@ -155,13 +155,14 @@ let
       home = jdk;
     };
 
-    meta = (import ../openjdk/meta.nix lib version) // {
+    meta = {
       description = "Certified builds of OpenJDK";
       longDescription = ''
         Certified builds of OpenJDK that can be deployed across multiple
         operating systems, containers, hypervisors and Cloud platforms.
       '';
       homepage = "https://www.azul.com/products/zulu/";
+      license = lib.licenses.gpl2Only;
       mainProgram = "java";
       maintainers = [ ];
       platforms = builtins.attrNames dists;
