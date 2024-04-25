From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cometbft: init at 0.38.7
Date: Thu, 25 Apr 2024 23:29:20 +0000
Message-ID: <306876.patch.a8d87895ad94@nixpkgs.nixlore.dev>
In-Reply-To: <306876@nixpkgs.nixlore.dev>
References: <306876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306876/commits/a8d87895ad94bd98696c36f0f4f7dbb1ccfd16f0
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/cometbft/default.nix          | 25 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/applications/blockchains/cometbft/default.nix

diff --git a/pkgs/applications/blockchains/cometbft/default.nix b/pkgs/applications/blockchains/cometbft/default.nix
new file mode 100644
index 000000000000..59bc4dabec5d
--- /dev/null
+++ b/pkgs/applications/blockchains/cometbft/default.nix
@@ -0,0 +1,25 @@
+{ lib, fetchFromGitHub, buildGoModule }:
+
+buildGoModule rec {
+  pname = "cometbft";
+  version = "0.38.7";
+
+  src = fetchFromGitHub {
+    owner = "cometbft";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-YDk9Xcv+R1RoS1KWqlhJoTGs7p3sNxguGmnlP8D5peg=";
+  };
+
+  vendorHash = "sha256-Z6Rzc3fMX2F/4jep/u1x/qAkfIKioq9L7jxmlbuFskQ=";
+
+  subPackages = [ "cmd/cometbft" ];
+
+  meta = with lib; {
+    description = "Byzantine-Fault Tolerant State Machine Replication. Or Blockchain, for short.";
+    homepage = "https://cometbft.com/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ alexfmpe jakzale ];
+    platforms = platforms.linux ++ platforms.darwin;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 628cbadf9136..7d95fbcd1a76 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36194,6 +36194,8 @@ with pkgs;
 
   charge-lnd = callPackage ../applications/blockchains/charge-lnd { };
 
+  cometbft = callPackage ../applications/blockchains/cometbft { };
+
   cryptop = python3.pkgs.callPackage ../applications/blockchains/cryptop { };
 
   dcrctl = callPackage ../applications/blockchains/dcrctl { };
