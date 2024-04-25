From: "Will Lucas" <mevatron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add special plugin fixes
Date: Thu, 25 Apr 2024 01:47:23 +0000
Message-ID: <306677.patch.b48ea4cccd40@nixpkgs.nixlore.dev>
In-Reply-To: <306677@nixpkgs.nixlore.dev>
References: <306677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306677/commits/b48ea4cccd4082e00f6b0ea284db38f993b82254
X-GitHub-Login: mevatron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/plugins/specialPlugins.nix           | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/jetbrains/plugins/specialPlugins.nix b/pkgs/applications/editors/jetbrains/plugins/specialPlugins.nix
index e6e00962c9de..823f42196837 100644
--- a/pkgs/applications/editors/jetbrains/plugins/specialPlugins.nix
+++ b/pkgs/applications/editors/jetbrains/plugins/specialPlugins.nix
@@ -1,4 +1,4 @@
-{ delve, autoPatchelfHook, stdenv, lib, glibc, gcc-unwrapped }:
+{ delve, autoPatchelfHook, stdenv, lib, glibc, gcc-unwrapped, musl }:
 # This is a list of plugins that need special treatment. For example, the go plugin (id is 9568) comes with delve, a
 # debugger, but that needs various linking fixes. The changes here replace it with the system one.
 {
@@ -60,6 +60,11 @@
       fix_offset PRELUDE_POSITION
     '';
   };
+  "21060" = {
+    # Nx Console
+    nativeBuildInputs = [ autoPatchelfHook ];
+    buildInputs = [ stdenv.cc.cc.lib musl ];
+  };
   "22407" = {
     # Rust
     nativeBuildInputs = [ autoPatchelfHook ];
