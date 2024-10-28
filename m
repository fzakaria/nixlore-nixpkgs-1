From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libuv: 1.48.0 -> 1.49.1
Date: Mon, 28 Oct 2024 19:30:13 +0000
Message-ID: <351964.patch.0220aa0d4f2b@nixpkgs.nixlore.dev>
In-Reply-To: <351964@nixpkgs.nixlore.dev>
References: <351964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351964/commits/0220aa0d4f2b4dfda961a2ae5885c3755674114e
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libuv/default.nix |  4 ++--
 pkgs/development/web/nodejs/v18.nix          | 11 +++++++++++
 pkgs/development/web/nodejs/v20.nix          | 11 +++++++++++
 pkgs/development/web/nodejs/v22.nix          | 11 +++++++++++
 4 files changed, 35 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libuv/default.nix b/pkgs/development/libraries/libuv/default.nix
index 7f9aac48e725..081794143976 100644
--- a/pkgs/development/libraries/libuv/default.nix
+++ b/pkgs/development/libraries/libuv/default.nix
@@ -23,14 +23,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.48.0";
+  version = "1.49.1";
   pname = "libuv";
 
   src = fetchFromGitHub {
     owner = "libuv";
     repo = "libuv";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-U68BmIQNpmIy3prS7LkYl+wvDJQNikoeFiKh50yQFoA=";
+    hash = "sha256-S1vHNLnGy5djEci7kPcfuIB7et1E6iTUkJy2U2OGZSE=";
   };
 
   outputs = [ "out" "dev" ];
diff --git a/pkgs/development/web/nodejs/v18.nix b/pkgs/development/web/nodejs/v18.nix
index 556e163e3ae9..9be1a2467f5d 100644
--- a/pkgs/development/web/nodejs/v18.nix
+++ b/pkgs/development/web/nodejs/v18.nix
@@ -146,5 +146,16 @@ buildNodejs {
       url = "https://github.com/nodejs/node/commit/0f7bdcc17fbc7098b89f238f4bd8ecad9367887b.patch?full_index=1";
       hash = "sha256-lXx6QyD2anlY9qAwjNMFM2VcHckBshghUF1NaMoaNl4=";
     })
+
+    # Patches for libuv
+    # https://github.com/nodejs/node/pull/55114#issue-2547473141
+    (fetchpatch2 {
+      url = "https://github.com/nodejs/node/commit/f97865fab436fba24b46dad14435ec4b482243a2.patch?full_index=1";
+      hash = "sha256-Av13UX6e21omJhHJrJCTOm/51yqcvQDng24dnkAjPqs=";
+    })
+    (fetchpatch2 {
+      url = "https://github.com/nodejs/node/commit/54d55f2337ebe04451da770935ad453accb147f9.patch?full_index=1";
+      hash = "sha256-FGI6LiXw1WZGOEq3041wsd9XSuK6skLkZHqv6HhXC2k=";
+    })
   ] ++ gypPatches;
 }
diff --git a/pkgs/development/web/nodejs/v20.nix b/pkgs/development/web/nodejs/v20.nix
index 4b0be19dad77..d09b882b2c86 100644
--- a/pkgs/development/web/nodejs/v20.nix
+++ b/pkgs/development/web/nodejs/v20.nix
@@ -48,5 +48,16 @@ buildNodejs {
       url = "https://github.com/nodejs/node/commit/0f7bdcc17fbc7098b89f238f4bd8ecad9367887b.patch?full_index=1";
       hash = "sha256-lXx6QyD2anlY9qAwjNMFM2VcHckBshghUF1NaMoaNl4=";
     })
+
+    # Patches for libuv
+    # https://github.com/nodejs/node/pull/55114#issue-2547473141
+    (fetchpatch2 {
+      url = "https://github.com/nodejs/node/commit/f97865fab436fba24b46dad14435ec4b482243a2.patch?full_index=1";
+      hash = "sha256-Av13UX6e21omJhHJrJCTOm/51yqcvQDng24dnkAjPqs=";
+    })
+    (fetchpatch2 {
+      url = "https://github.com/nodejs/node/commit/54d55f2337ebe04451da770935ad453accb147f9.patch?full_index=1";
+      hash = "sha256-FGI6LiXw1WZGOEq3041wsd9XSuK6skLkZHqv6HhXC2k=";
+    })
   ] ++ gypPatches;
 }
diff --git a/pkgs/development/web/nodejs/v22.nix b/pkgs/development/web/nodejs/v22.nix
index 6a71b0056bf7..1c7078a94d68 100644
--- a/pkgs/development/web/nodejs/v22.nix
+++ b/pkgs/development/web/nodejs/v22.nix
@@ -18,5 +18,16 @@ buildNodejs {
     ./node-npm-build-npm-package-logic.patch
     ./use-correct-env-in-tests.patch
     ./bin-sh-node-run-v22.patch
+
+    # Patches for libuv
+    # https://github.com/nodejs/node/pull/55114#issue-2547473141
+    (fetchpatch2 {
+      url = "https://github.com/nodejs/node/commit/f97865fab436fba24b46dad14435ec4b482243a2.patch?full_index=1";
+      hash = "sha256-Av13UX6e21omJhHJrJCTOm/51yqcvQDng24dnkAjPqs=";
+    })
+    (fetchpatch2 {
+      url = "https://github.com/nodejs/node/commit/54d55f2337ebe04451da770935ad453accb147f9.patch?full_index=1";
+      hash = "sha256-FGI6LiXw1WZGOEq3041wsd9XSuK6skLkZHqv6HhXC2k=";
+    })
   ];
 }
