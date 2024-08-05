From: "Yueh-Shun Li" <44064051+ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] singularity-tools: move defaultSingularity let-in to the top
Date: Mon, 05 Aug 2024 09:13:52 +0000
Message-ID: <332437.patch.ae8017ec0b7f@nixpkgs.nixlore.dev>
In-Reply-To: <332437@nixpkgs.nixlore.dev>
References: <332437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332437/commits/ae8017ec0b7fac74115ebc274df46d8390bb3af2
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/singularity-tools/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/singularity-tools/default.nix b/pkgs/build-support/singularity-tools/default.nix
index 665ac75ab851..a1af873186b1 100644
--- a/pkgs/build-support/singularity-tools/default.nix
+++ b/pkgs/build-support/singularity-tools/default.nix
@@ -15,6 +15,10 @@
   singularity,
   storeDir ? builtins.storeDir,
 }:
+
+let
+  defaultSingularity = singularity;
+in
 rec {
   shellScript =
     name: text:
@@ -39,9 +43,6 @@ rec {
     '';
 
   buildImage =
-    let
-      defaultSingularity = singularity;
-    in
     {
       name,
       contents ? [ ],
