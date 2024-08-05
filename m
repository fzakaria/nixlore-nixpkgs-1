From: "harrys522" <hsackman@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] Added openmesh-core to packages
Date: Mon, 05 Aug 2024 04:06:21 +0000
Message-ID: <332392.patch.8773cfd96391@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/8773cfd96391132b246eeeffa30ed5d5fd75497c
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 packages/openmesh-core/default.nix | 37 ++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 packages/openmesh-core/default.nix

diff --git a/packages/openmesh-core/default.nix b/packages/openmesh-core/default.nix
new file mode 100644
index 000000000000..0536fa50b658
--- /dev/null
+++ b/packages/openmesh-core/default.nix
@@ -0,0 +1,37 @@
+{ 
+  pkgs ? import <nixpkgs> { system = builtins.currentSystem; }
+, lib ? pkgs.lib
+, stdenv ? pkgs.stdenv
+, buildGoModule ? pkgs.buildGoModule
+, fetchFromGithub ? pkgs.fetchFromGitHub
+}:
+
+let
+  bins = [ 
+    "openmesh-core"
+  ];
+
+  in buildGoModule rec {
+    pname = "openmesh-core";
+    version = "0.0.0";
+
+    src = fetchFromGitHub {
+      owner = "Openmesh-Network";
+      repo = "core";
+      rev = "v${version}";
+      sha256 = "1v23liwbdljbib4rkvfbd3bj0qf4js5p36krqwwiav11vq0ac9a8"; # Unfinished commit
+    };
+    
+    vendorHash = lib.fakeHash;
+
+    outputs = [ "out" ] ++ bins;
+
+    tags = [ "xnode" "openmesh" ];
+
+    meta = with lib; {
+      homepage = "https://openmesh.network/";
+      description = "Implementation of an Openmesh Network node";
+      license = with licenses; [ asl20 ];
+      maintainers = with maintainers; [ harrys522 ];
+    };
+  }
\ No newline at end of file
