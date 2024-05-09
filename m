From: "Denis Raison" <deeraison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adding mirrord dev tool
Date: Thu, 09 May 2024 00:31:11 +0000
Message-ID: <310241.patch.cf7ac3e91cf4@nixpkgs.nixlore.dev>
In-Reply-To: <310241@nixpkgs.nixlore.dev>
References: <310241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310241/commits/cf7ac3e91cf4d1031091db4d22ef86f13663e692
X-GitHub-Login: denisraison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/mirrord/default.nix | 51 ++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/development/tools/mirrord/default.nix

diff --git a/pkgs/development/tools/mirrord/default.nix b/pkgs/development/tools/mirrord/default.nix
new file mode 100644
index 000000000000..11a083f47aa3
--- /dev/null
+++ b/pkgs/development/tools/mirrord/default.nix
@@ -0,0 +1,51 @@
+{ stdenv, fetchurl, lib, unzip }:
+let
+  inherit (stdenv.hostPlatform) system;
+  throwSystem = throw "Unsupported system: ${system}";
+
+  plat = {
+    x86_64-linux = "linux_x86_64";
+    x86_64-darwin = "mac_universal";
+    aarch64-linux = "linux_aarch64";
+    aarch64-darwin = "mac_universal";
+  }.${system} or throwSystem;
+
+  sha256 = {
+    x86_64-linux = "0iqmgvbjpsls28ky1r3milzy44jjz7hf70b0vvhby5xnwbc38bx2";
+    x86_64-darwin = "1w2bhsh8q9yqbp4y9a1g3rzf9b5nby42qas2531pkf1jzl06di44";
+    aarch64-linux = "0vj8wv8plm1pj10p2p1g5g50h9l7i5qzag5n3frgpsaz4dd53rkj";
+    aarch64-darwin = "1w2bhsh8q9yqbp4y9a1g3rzf9b5nby42qas2531pkf1jzl06di44";
+  }.${system} or throwSystem;
+in
+  stdenv.mkDerivation rec {
+    pname = "mirrord";
+    version = "3.100.1";
+
+    src = fetchurl {
+      url = "https://github.com/metalbear-co/${pname}/releases/download/${version}/${pname}_${plat}.zip";
+      inherit sha256;
+    };
+
+    nativeBuildInputs = [ unzip ];
+    dontBuild = true;
+    dontConfigure = true;
+    noDumpEnvVars = true;
+
+    unpackPhase = ''
+      mkdir -p $out/unpacked
+      unzip $src -d $out/unpacked
+    '';
+
+    installPhase = ''
+      mkdir -p $out/bin
+      mv $out/unpacked/* $out/bin/
+      chmod +x $out/bin/*
+    '';
+
+    meta = {
+      description = "mirrord lets developers run local processes in the context of their Kubernetes environment";
+      homepage = "https://github.com/metalbear-co/mirrord";
+      license = lib.licenses.mit;
+      platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" "aarch64-darwin" ];
+    };
+  }
