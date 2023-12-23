From: "Chris W Jones" <chris@christopherjones.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Adds terrapin scanner to test for vulnerable SSH servers
Date: Sat, 23 Dec 2023 02:56:22 +0000
Message-ID: <276183.patch.737b10896ea7@nixpkgs.nixlore.dev>
In-Reply-To: <276183@nixpkgs.nixlore.dev>
References: <276183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276183/commits/737b10896ea7bc804de694d9b969d40fe03bce21
X-GitHub-Login: magikid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../security/terrapin-scanner/default.nix     | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/tools/security/terrapin-scanner/default.nix

diff --git a/pkgs/tools/security/terrapin-scanner/default.nix b/pkgs/tools/security/terrapin-scanner/default.nix
new file mode 100644
index 000000000000..fe7bc2f2cd89
--- /dev/null
+++ b/pkgs/tools/security/terrapin-scanner/default.nix
@@ -0,0 +1,26 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  name = "terrapin-scanner-${version}";
+  version = "1.1.0";
+
+  vendorHash = "sha256-skYMlL9SbBoC89tFCTIzyRViEJaviXENASEqr6zSvoo=";
+
+  src = fetchFromGitHub{
+    owner = "RUB-NDS";
+    repo = "Terrapin-Scanner";
+    rev = "v${version}";
+    sha256 = "d0aAs9dT74YQkzDQnmeEo+p/RnPHeG2+SgCCF/t1F+w=";
+  };
+
+  buildPhase = ''
+    go install
+  '';
+
+  meta = with lib; {
+    description = "This tool can be used to determine the vulnerability of an SSH client or server against the Terrapin Attack..";
+    homepage = https://github.com/RUB-NDS/Terrapin-Scanner;
+    license = licenses.asl20;
+    platforms = platforms.linux;
+  };
+}
