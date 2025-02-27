From: "Brian McGillion" <bmg.avoin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemu: 9.2.0 -> 9.2.2
Date: Thu, 27 Feb 2025 05:09:50 +0000
Message-ID: <385474.patch.a74921dc761f@nixpkgs.nixlore.dev>
In-Reply-To: <385474@nixpkgs.nixlore.dev>
References: <385474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385474/commits/a74921dc761f6054dee0bca87220ba20bacfae9e
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: #385407

The hash seems to have changed between #381882 being committed and now.
and it is stuck in staging

https://nixpk.gs/pr-tracker.html?pr=381882

and use this opportunity to bump to 9.2.2

Signed-off-by: Brian McGillion <bmg.avoin@gmail.com>
---
 pkgs/applications/virtualization/qemu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index fb87e95a9535..a803fa1f9e0f 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -70,11 +70,11 @@ stdenv.mkDerivation (finalAttrs: {
     + lib.optionalString nixosTestRunner "-for-vm-tests"
     + lib.optionalString toolsOnly "-utils"
     + lib.optionalString userOnly "-user";
-  version = "9.2.0";
+  version = "9.2.2";
 
   src = fetchurl {
     url = "https://download.qemu.org/qemu-${finalAttrs.version}.tar.xz";
-    hash = "sha256-+FnwvGXh9TPQQLvoySvP7O5a8skhpmh8ZS+0TQib2JQ=";
+    hash = "sha256-dS6u63cpI6c9U2sjHgW8wJybH1FpCkGtmXPZAOTsn78=";
   };
 
   depsBuildBuild = [ buildPackages.stdenv.cc ]
