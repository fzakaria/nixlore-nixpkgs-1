From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] incus-lts: apply qemu 9.1 patches
Date: Sun, 08 Sep 2024 15:37:49 +0000
Message-ID: <340538.patch.5f774de5292a@nixpkgs.nixlore.dev>
In-Reply-To: <340538@nixpkgs.nixlore.dev>
References: <340538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340538/commits/5f774de5292aa9f35d2a6f51d33dc5227e291e2f
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/incus/lts.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/incus/lts.nix b/pkgs/by-name/in/incus/lts.nix
index 3e266bd1e446..ec0a38efb466 100644
--- a/pkgs/by-name/in/incus/lts.nix
+++ b/pkgs/by-name/in/incus/lts.nix
@@ -2,7 +2,12 @@ import ./generic.nix {
   hash = "sha256-8GgzMiXn/78HkMuJ49cQA9BEQVAzPbG7jOxTScByR6Q=";
   version = "6.0.1";
   vendorHash = "sha256-dFg3LSG/ao73ODWcPDq5s9xUjuHabCMOB2AtngNCrlA=";
-  patches = [ ];
+  patches = [
+    # qemu 9.1 compat, remove when added to LTS
+    ./572afb06f66f83ca95efa1b9386fceeaa1c9e11b.patch
+    ./58eeb4eeee8a9e7f9fa9c62443d00f0ec6797078.patch
+    ./0c37b7e3ec65b4d0e166e2127d9f1835320165b8.patch
+  ];
   lts = true;
   updateScriptArgs = "--lts=true --regex '6.0.*'";
 }
