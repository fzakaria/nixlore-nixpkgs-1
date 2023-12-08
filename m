From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/40] darwin-stubs: Point to locally generated stubs
Date: Fri, 08 Dec 2023 22:33:31 +0000
Message-ID: <273017.patch.7e049e63c866@nixpkgs.nixlore.dev>
In-Reply-To: <273017@nixpkgs.nixlore.dev>
References: <273017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273017/commits/7e049e63c866e677c1f10d492226447a453c3088
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Get the stubs from GitHub so Hydra will be able to build these changes.

TODO: PR to NixOS/darwin-stubs and point the source there as an
      authoritative location.
---
 .../darwin/darwin-stubs/10.13.6.nix            | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)
 create mode 100644 pkgs/os-specific/darwin/darwin-stubs/10.13.6.nix

diff --git a/pkgs/os-specific/darwin/darwin-stubs/10.13.6.nix b/pkgs/os-specific/darwin/darwin-stubs/10.13.6.nix
new file mode 100644
index 000000000000..8d288c067bd9
--- /dev/null
+++ b/pkgs/os-specific/darwin/darwin-stubs/10.13.6.nix
@@ -0,0 +1,18 @@
+{ stdenvNoCC, fetchurl }:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "darwin-stubs";
+  version = "10.13.6";
+
+  src = fetchurl {
+    url = "https://github.com/toonn/darwin-stubs/archive/macOS-10.13.tar.gz";
+    sha256 = "sha256-aNPybi1326JbW3MxsmhttGKIQ4s0XBit850Ptoj5beI=";
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir $out
+    mv stubs/${version}/* $out
+  '';
+}
