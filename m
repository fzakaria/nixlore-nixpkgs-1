From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.taskwarrior: fix bounds error
Date: Fri, 04 Apr 2025 22:36:41 +0000
Message-ID: <396136.patch.c44749debf49@nixpkgs.nixlore.dev>
In-Reply-To: <396136@nixpkgs.nixlore.dev>
References: <396136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396136/commits/c44749debf49549417a964786fe680bb91dff2d3
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 6ed2a1874d01..09176637f294 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2675,6 +2675,14 @@ self: super: {
     '';
   }) super.feedback;
 
+  # https://github.com/maralorn/haskell-taskwarrior/pull/12
+  taskwarrior = appendPatches [
+    (fetchpatch {
+      url = "https://github.com/maralorn/haskell-taskwarrior/commit/b846c6ae64e716dca2d44488f60fee3697b5322d.patch";
+      sha256 = "sha256-fwBYBmw9Jva2UEPQ6E/5/HBA8ZDiM7/QQQDBp3diveU=";
+    })
+  ] super.taskwarrior;
+
   testcontainers = lib.pipe super.testcontainers [
     dontCheck   # Tests require docker
     doJailbreak # https://github.com/testcontainers/testcontainers-hs/pull/58
