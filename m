From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] emiluaPlugins: init scope
Date: Thu, 05 Sep 2024 20:24:29 +0000
Message-ID: <339898.patch.93bd1ce196ee@nixpkgs.nixlore.dev>
In-Reply-To: <339898@nixpkgs.nixlore.dev>
References: <339898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339898/commits/93bd1ce196eef1767a73f152f105571142dad247
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/top-level/all-packages.nix   | 5 ++++-
 pkgs/top-level/emilua-plugins.nix | 6 ++++++
 2 files changed, 10 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/top-level/emilua-plugins.nix

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 804ab2b4ac35..2fca084f0e93 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16630,7 +16630,10 @@ with pkgs;
   zuo = callPackage ../development/interpreters/zuo { };
 
   ### LUA interpreters
-  emilua = callPackage ../development/interpreters/emilua { };
+  emiluaPlugins = callPackage ./emilua-plugins.nix {}
+    (callPackage ../development/interpreters/emilua { });
+
+  inherit (emiluaPlugins) emilua;
 
   luaInterpreters = callPackage ./../development/interpreters/lua-5 { };
   inherit (luaInterpreters) lua5_1 lua5_2 lua5_2_compat lua5_3 lua5_3_compat lua5_4 lua5_4_compat luajit_2_1 luajit_2_0 luajit_openresty;
diff --git a/pkgs/top-level/emilua-plugins.nix b/pkgs/top-level/emilua-plugins.nix
new file mode 100644
index 000000000000..e411b696900f
--- /dev/null
+++ b/pkgs/top-level/emilua-plugins.nix
@@ -0,0 +1,6 @@
+{lib, newScope, pkgs, config }:
+
+emilua:
+  (lib.makeScope newScope (self: {
+    inherit emilua;
+  }))
