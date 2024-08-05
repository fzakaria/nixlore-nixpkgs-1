From: "harrys522" <hsackman@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] Basic python skeleton for admin service
Date: Mon, 05 Aug 2024 04:06:24 +0000
Message-ID: <332392.patch.32476e9138c1@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/32476e9138c174fd875078a87fa02dc87ad389a3
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 packages/openmesh-core/default.nix | 46 ++++++++++++++++++++++++++++++
 xnode-admin-service/default.nix    | 25 ++++++++++++++++
 2 files changed, 71 insertions(+)
 create mode 100644 packages/openmesh-core/default.nix
 create mode 100644 xnode-admin-service/default.nix

diff --git a/packages/openmesh-core/default.nix b/packages/openmesh-core/default.nix
new file mode 100644
index 000000000000..2ee52611c144
--- /dev/null
+++ b/packages/openmesh-core/default.nix
@@ -0,0 +1,46 @@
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
+    "core"
+  ];
+
+  in buildGoModule rec {
+    pname = "openmesh-core";
+    version = "0.0.0";
+
+    src = fetchFromGitHub {
+      owner = "Openmesh-Network";
+      repo = "core";
+      rev = "55a5e37ef2b750b1b775aff3200c3fc001b163a8";
+      sha256 = "1wjmpjrvv4k0c8pjgyacyr1gfr08q1ff1m1hcmnm35z2akz7n5rx"; # Unfinished commit
+    };
+    
+    #vendorHash = lib.fakeHash;
+    vendorHash = "sha256-DlbPQgYo/pjTAbI1Fxi7atPxRUtWu5rF2tRtCP/XYTs=";
+    doCheck = false;
+    outputs = [ "out" ] ++ bins;
+
+    # Move binaries to separate outputs and symlink them back to $out
+    postInstall = lib.concatStringsSep "\n" (
+      builtins.map (bin: "mkdir -p \$${bin}/bin && mv $out/bin/${bin} \$${bin}/bin/ && ln -s \$${bin}/bin/${bin} $out/bin/ && 
+      cp -r cbft-home $out/bin/cbft-home && cp config.yml $out/bin/config.yml && [cometbft init cmd]"
+      ) bins
+    );
+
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
diff --git a/xnode-admin-service/default.nix b/xnode-admin-service/default.nix
new file mode 100644
index 000000000000..d791f6c74ee4
--- /dev/null
+++ b/xnode-admin-service/default.nix
@@ -0,0 +1,25 @@
+{ pkgs, lib, stdenv, buildPythonPackage, fetchFromGitHub, py,  }:
+
+buildPythonPackage rec {
+  pname = "xnode-admin";
+  version = "0.0.0";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "Openmesh-Network";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "09lr38d9f9y9dk7g0mjhwx3qsg8dv12pdrpqb888k2njjk7a862r"; # Unfinished commit
+  };
+
+  propagatedBuildInputs = [
+    gitpython
+  ];
+
+  meta = with lib; {
+      homepage = "https://openmesh.network/";
+      description = "Agent service for Xnode reconfiguration and management";
+      license = with licenses; [ x ];
+      maintainers = with maintainers; [ harrys522 ];
+    };
+}
\ No newline at end of file
