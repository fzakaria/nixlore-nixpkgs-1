From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] zulu22: drop
Date: Tue, 17 Sep 2024 21:39:55 +0000
Message-ID: <342653.patch.35cc1474efc9@nixpkgs.nixlore.dev>
In-Reply-To: <342653@nixpkgs.nixlore.dev>
References: <342653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342653/commits/35cc1474efc9464798a6aaeacbf65466f6769c33
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, nobody even got around to making an alias for this one…
---
 pkgs/development/compilers/zulu/22.nix | 42 --------------------------
 1 file changed, 42 deletions(-)
 delete mode 100644 pkgs/development/compilers/zulu/22.nix

diff --git a/pkgs/development/compilers/zulu/22.nix b/pkgs/development/compilers/zulu/22.nix
deleted file mode 100644
index 93891d6511c7..000000000000
--- a/pkgs/development/compilers/zulu/22.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{ callPackage
-, enableJavaFX ? false
-, ...
-}@args:
-
-callPackage ./common.nix ({
-  # Details from https://www.azul.com/downloads/?version=java-22-lts&package=jdk
-  # Note that the latest build may differ by platform
-  dists = {
-    x86_64-linux = {
-      zuluVersion = "22.28.91";
-      jdkVersion = "22.0.0";
-      hash =
-        if enableJavaFX then "sha256-+qUrZ+GlspSP3RLTAbgEtFm0B0fzX/VD1WUl6mk2c/0="
-        else "sha256-HvMiODsz+puu1xtxG2RRXH/PWCk91PGNZ7UcOd9orqQ=";
-    };
-
-    aarch64-linux = {
-      zuluVersion = "22.28.91";
-      jdkVersion = "22.0.0";
-      hash =
-        if enableJavaFX then throw "JavaFX is not available for aarch64-linux"
-        else "sha256-3RLNNEbMk5wAZsQmbQj/jpx9iTL/yr9N3wL4t7m6c+s=";
-    };
-
-    x86_64-darwin = {
-      zuluVersion = "22.28.91";
-      jdkVersion = "22.0.0";
-      hash =
-        if enableJavaFX then "sha256-QkFwbc2YFEWb5rddhH4a+zmtsrXxUBSuS8yg9qUb728="
-        else "sha256-Y6PSNQjHRXukwux2sVbvpTIqT+Cg+KeG1C0iSEwyKZw=";
-    };
-
-    aarch64-darwin = {
-      zuluVersion = "22.28.91";
-      jdkVersion = "22.0.0";
-      hash =
-        if enableJavaFX then "sha256-256UP6MtUReQYqCKVt0ThN9BVDyKLAMXQTdpcDB9t24="
-        else "sha256-o0VkWB4+PzBmNNWy+FZlyjTgukBTe6owfydb3YNfEE0=";
-    };
-  };
-} // builtins.removeAttrs args [ "callPackage" ])
