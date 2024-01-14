From: "Tulili" <tulilirockz@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pkgs.writers add snu, lua and ruby
Date: Sun, 14 Jan 2024 23:32:15 +0000
Message-ID: <281039.patch.05ad04bdd339@nixpkgs.nixlore.dev>
In-Reply-To: <281039@nixpkgs.nixlore.dev>
References: <281039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281039/commits/05ad04bdd339da27b207fec7157e7701e881a36e
X-GitHub-Login: tulilirockz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/writers/scripts.nix | 40 ++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index 184ecee68777..c268876e1e27 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -185,6 +185,46 @@ rec {
   writeHaskellBin = name:
     writeHaskell "/bin/${name}";
 
+  # Like writeScript but the first line is a shebang to nu
+  #
+  # Example:
+  #   writeNu "example" ''
+  #     echo hello world
+  #   ''
+  writeNu = makeScriptWriter {
+    interpreter = "${pkgs.nushell}/bin/nu --no-config-file";
+  };
+
+  # Like writeScriptBin but the first line is a shebang to nu
+  writeNuBin = name:
+    writeNu "/bin/${name}";
+
+  # Like writeScript but the first line is a shebang to ruby
+  #
+  # Example:
+  #   writeRuby "example" ''
+  #    puts "hello world"
+  #   ''
+  writeRuby = makeScriptWriter {
+    interpreter = "${pkgs.ruby}/bin/ruby";
+  };
+
+  writeRubyBin = name:
+    writeRuby "/bin/${name}";
+
+  # Like writeScript but the first line is a shebang to lua
+  #
+  # Example:
+  #   writeLua "example" ''
+  #    print("hello world")
+  #   ''
+  writeLua = makeScriptWriter {
+    interpreter = "${pkgs.lua}/bin/lua";
+  };
+
+  writeLuaBin = name:
+    writeLua "/bin/${name}";
+
   writeRust = name: {
       rustc ? pkgs.rustc,
       rustcArgs ? [],
